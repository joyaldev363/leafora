import 'dart:io';
import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_datasource.dart';
import '../models/profile_model.dart';

/// Production implementation of [ProfileRepository].
class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this.remoteDataSource);

  final ProfileRemoteDataSource remoteDataSource;

  @override
  Future<ProfileEntity> getProfile() async {
    return remoteDataSource.getProfile();
  }

  @override
  Future<ProfileEntity> updateProfile(ProfileEntity profile) async {
    final model = ProfileModel.fromEntity(profile);
    return remoteDataSource.updateProfile(model);
  }

  @override
  Future<String> uploadProfileImage(File file) async {
    return remoteDataSource.uploadProfileImage(file);
  }

  @override
  Future<ProfileStatsEntity> getProfileStats() async {
    return remoteDataSource.getProfileStats();
  }

  @override
  Future<void> signOut() async {
    return remoteDataSource.signOut();
  }
}
