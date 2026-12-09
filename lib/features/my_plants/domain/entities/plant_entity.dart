import 'package:flutter/foundation.dart';

/// Core domain entity representing an individual plant in the user's sanctuary.
@immutable
class PlantEntity {
  const PlantEntity({
    required this.id,
    required this.plantName,
    this.userId,
    this.scientificName,
    this.nickname,
    this.imageUrl,
    this.location = 'Living Room',
    this.category = 'Indoor',
    this.healthStatus = 'Healthy',
    this.wateringFrequency = 'Every 7 days',
    this.sunlightPreference = 'Bright, indirect',
    this.fertilizerFrequency = 'Every 30 days',
    this.lastWatered,
    this.createdAt,
  });

  final String id;
  final String? userId;
  final String plantName;
  final String? scientificName;
  final String? nickname;
  final String? imageUrl;
  final String location;
  final String category;
  final String healthStatus;
  final String wateringFrequency;
  final String sunlightPreference;
  final String fertilizerFrequency;
  final DateTime? lastWatered;
  final DateTime? createdAt;

  bool get isHealthy =>
      healthStatus.toLowerCase().contains('healthy') ||
      healthStatus.toLowerCase().contains('thriving');

  PlantEntity copyWith({
    String? id,
    String? userId,
    String? plantName,
    String? scientificName,
    String? nickname,
    String? imageUrl,
    String? location,
    String? category,
    String? healthStatus,
    String? wateringFrequency,
    String? sunlightPreference,
    String? fertilizerFrequency,
    DateTime? lastWatered,
    DateTime? createdAt,
  }) {
    return PlantEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      plantName: plantName ?? this.plantName,
      scientificName: scientificName ?? this.scientificName,
      nickname: nickname ?? this.nickname,
      imageUrl: imageUrl ?? this.imageUrl,
      location: location ?? this.location,
      category: category ?? this.category,
      healthStatus: healthStatus ?? this.healthStatus,
      wateringFrequency: wateringFrequency ?? this.wateringFrequency,
      sunlightPreference: sunlightPreference ?? this.sunlightPreference,
      fertilizerFrequency: fertilizerFrequency ?? this.fertilizerFrequency,
      lastWatered: lastWatered ?? this.lastWatered,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PlantEntity &&
        other.id == id &&
        other.plantName == plantName &&
        other.nickname == nickname &&
        other.healthStatus == healthStatus &&
        other.location == location &&
        other.category == category &&
        other.imageUrl == imageUrl;
  }

  @override
  int get hashCode => Object.hash(
        id,
        plantName,
        nickname,
        healthStatus,
        location,
        category,
        imageUrl,
      );
}
