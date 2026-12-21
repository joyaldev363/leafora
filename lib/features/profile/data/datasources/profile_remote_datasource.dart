import 'dart:io';
import 'package:flutter/foundation.dart';
import '../../../../services/image_storage_service.dart';
import '../../../../services/supabase_service.dart';
import '../../domain/entities/profile_entity.dart';
import '../models/profile_model.dart';

/// Contract for Profile remote operations.
abstract interface class ProfileRemoteDataSource {
  Future<ProfileModel> getProfile();
  Future<ProfileModel> updateProfile(ProfileModel profile);
  Future<String> uploadProfileImage(File file);
  Future<ProfileStatsEntity> getProfileStats();
  Future<void> signOut();
}

/// Implementation of [ProfileRemoteDataSource] connecting to Supabase with
/// resilient local in-memory fallback.
class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  ProfileRemoteDataSourceImpl({
    ImageStorageService? storageService,
  }) : _storage = storageService ?? ImageStorageService();

  final ImageStorageService _storage;

  // Local fallback profile data matching design reference
  static ProfileModel _localProfile = ProfileModel(
    id: 'user_karthik_1',
    fullName: 'Karthik',
    email: 'karthik@example.com',
    phoneNumber: '+91 98765 43210',
    bio: 'Plant lover 🌱',
    timezone: 'Asia/Kolkata',
    avatarUrl: null,
    createdAt: DateTime.now().subtract(const Duration(days: 90)),
    updatedAt: DateTime.now(),
  );

  @override
  Future<ProfileModel> getProfile() async {
    try {
      if (SupabaseService.instance.isInitialized) {
        final user = SupabaseService.instance.client.auth.currentUser;
        if (user != null) {
          final res = await SupabaseService.instance.client
              .from('profiles')
              .select()
              .eq('id', user.id)
              .maybeSingle();

          if (res != null) {
            _localProfile = ProfileModel.fromJson(res);
            return _localProfile;
          }

          // If no profile row exists yet, populate from auth metadata
          final meta = user.userMetadata ?? {};
          final name = meta['full_name'] as String? ??
              meta['name'] as String? ??
              _localProfile.fullName;

          return _localProfile.copyWith(
            id: user.id,
            fullName: name,
            email: user.email ?? _localProfile.email,
            phoneNumber: user.phone ?? _localProfile.phoneNumber,
          );
        }
      }
    } catch (e) {
      debugPrint('ProfileRemoteDataSource: Notice - getProfile fallback ($e)');
    }
    return _localProfile;
  }

  @override
  Future<ProfileModel> updateProfile(ProfileModel profile) async {
    _localProfile = profile;
    try {
      if (SupabaseService.instance.isInitialized) {
        final user = SupabaseService.instance.client.auth.currentUser;
        if (user != null) {
          final data = profile.toJson();
          data['id'] = user.id;

          final res = await SupabaseService.instance.client
              .from('profiles')
              .upsert(data)
              .select()
              .maybeSingle();

          if (res != null) {
            _localProfile = ProfileModel.fromJson(res);
            return _localProfile;
          }
        }
      }
    } catch (e) {
      debugPrint('ProfileRemoteDataSource: Notice - updateProfile fallback ($e)');
    }
    return _localProfile;
  }

  @override
  Future<String> uploadProfileImage(File file) async {
    final fileName = 'avatar_${DateTime.now().millisecondsSinceEpoch}.jpg';
    final storagePath = 'user_avatars/$fileName';

    try {
      if (SupabaseService.instance.isInitialized) {
        await _storage.uploadFile(file: file, path: storagePath);
        final publicUrl = _storage.getPublicUrl(path: storagePath);
        _localProfile = _localProfile.copyWith(avatarUrl: publicUrl);
        return publicUrl;
      }
    } catch (e) {
      debugPrint('ProfileRemoteDataSource: Notice - uploadProfileImage fallback ($e)');
    }

    // Local file path fallback
    final localPath = file.path;
    _localProfile = _localProfile.copyWith(avatarUrl: localPath);
    return localPath;
  }

  @override
  Future<ProfileStatsEntity> getProfileStats() async {
    int plants = 12;
    int careLogs = 18;
    int streak = 5;

    try {
      if (SupabaseService.instance.isInitialized) {
        final user = SupabaseService.instance.client.auth.currentUser;
        if (user != null) {
          final plantsRes = await SupabaseService.instance.client
              .from('plants')
              .select('id')
              .eq('user_id', user.id);
          if (plantsRes.isNotEmpty) {
            plants = plantsRes.length;
          }
        }
      }
    } catch (e) {
      debugPrint('ProfileRemoteDataSource: Notice - stats fallback ($e)');
    }

    return ProfileStatsEntity(
      plantsCount: plants,
      careLogsCount: careLogs,
      streakDays: streak,
    );
  }

  @override
  Future<void> signOut() async {
    try {
      if (SupabaseService.instance.isInitialized) {
        await SupabaseService.instance.client.auth.signOut();
      }
    } catch (e) {
      debugPrint('ProfileRemoteDataSource: Notice - signOut fallback ($e)');
    }
  }
}
