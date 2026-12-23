import 'dart:io';
import '../entities/profile_entity.dart';

/// Contract interface for Profile operations.
abstract interface class ProfileRepository {
  /// Fetches current user profile.
  Future<ProfileEntity> getProfile();

  /// Updates existing user profile data.
  Future<ProfileEntity> updateProfile(ProfileEntity profile);

  /// Uploads profile image file and returns public storage URL.
  Future<String> uploadProfileImage(File file);

  /// Fetches profile statistics (plants, care logs, days streak).
  Future<ProfileStatsEntity> getProfileStats();

  /// Signs the user out of Leafora.
  Future<void> signOut();
}
