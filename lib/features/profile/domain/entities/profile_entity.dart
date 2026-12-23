import 'package:flutter/foundation.dart';

/// Core domain entity representing the user's profile in Leafora.
@immutable
class ProfileEntity {
  const ProfileEntity({
    required this.id,
    required this.fullName,
    required this.email,
    this.phoneNumber,
    this.avatarUrl,
    this.bio = 'Plant lover 🌱',
    this.timezone = 'Asia/Kolkata',
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String fullName;
  final String email;
  final String? phoneNumber;
  final String? avatarUrl;
  final String bio;
  final String timezone;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ProfileEntity copyWith({
    String? id,
    String? fullName,
    String? email,
    String? phoneNumber,
    String? avatarUrl,
    String? bio,
    String? timezone,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProfileEntity(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      timezone: timezone ?? this.timezone,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProfileEntity &&
        other.id == id &&
        other.fullName == fullName &&
        other.email == email &&
        other.avatarUrl == avatarUrl &&
        other.bio == bio &&
        other.timezone == timezone;
  }

  @override
  int get hashCode => Object.hash(id, fullName, email, avatarUrl, bio, timezone);
}

/// Entity representing the profile statistics (Plants, Care Logs, Streak).
@immutable
class ProfileStatsEntity {
  const ProfileStatsEntity({
    this.plantsCount = 0,
    this.careLogsCount = 0,
    this.streakDays = 0,
  });

  final int plantsCount;
  final int careLogsCount;
  final int streakDays;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProfileStatsEntity &&
        other.plantsCount == plantsCount &&
        other.careLogsCount == careLogsCount &&
        other.streakDays == streakDays;
  }

  @override
  int get hashCode => Object.hash(plantsCount, careLogsCount, streakDays);
}
