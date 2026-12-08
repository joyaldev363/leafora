import '../../domain/entities/plant_entity.dart';

/// Data model representing a plant with Supabase PostgreSQL row mapping.
class PlantModel extends PlantEntity {
  const PlantModel({
    required super.id,
    required super.plantName,
    super.userId,
    super.scientificName,
    super.nickname,
    super.imageUrl,
    super.location = 'Living Room',
    super.category = 'Indoor',
    super.healthStatus = 'Healthy',
    super.wateringFrequency = 'Every 7 days',
    super.sunlightPreference = 'Bright, indirect',
    super.fertilizerFrequency = 'Every 30 days',
    super.lastWatered,
    super.createdAt,
  });

  factory PlantModel.fromEntity(PlantEntity entity) {
    return PlantModel(
      id: entity.id,
      userId: entity.userId,
      plantName: entity.plantName,
      scientificName: entity.scientificName,
      nickname: entity.nickname,
      imageUrl: entity.imageUrl,
      location: entity.location,
      category: entity.category,
      healthStatus: entity.healthStatus,
      wateringFrequency: entity.wateringFrequency,
      sunlightPreference: entity.sunlightPreference,
      fertilizerFrequency: entity.fertilizerFrequency,
      lastWatered: entity.lastWatered,
      createdAt: entity.createdAt,
    );
  }

  factory PlantModel.fromJson(Map<String, dynamic> json) {
    return PlantModel(
      id: json['id'] as String,
      userId: json['user_id'] as String?,
      plantName: json['plant_name'] as String? ?? 'Plant',
      scientificName: json['scientific_name'] as String?,
      nickname: json['nickname'] as String?,
      imageUrl: json['image_url'] as String?,
      location: json['location'] as String? ?? 'Living Room',
      category: json['category'] as String? ?? 'Indoor',
      healthStatus: json['health_status'] as String? ?? 'Healthy',
      wateringFrequency:
          json['watering_frequency'] as String? ?? 'Every 7 days',
      sunlightPreference:
          json['sunlight_preference'] as String? ?? 'Bright, indirect',
      fertilizerFrequency:
          json['fertilizer_frequency'] as String? ?? 'Every 30 days',
      lastWatered: json['last_watered'] != null
          ? DateTime.tryParse(json['last_watered'] as String)
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'plant_name': plantName,
      'scientific_name': scientificName,
      'nickname': nickname,
      'image_url': imageUrl,
      'location': location,
      'category': category,
      'health_status': healthStatus,
      'watering_frequency': wateringFrequency,
      'sunlight_preference': sunlightPreference,
      'fertilizer_frequency': fertilizerFrequency,
      'last_watered': lastWatered?.toIso8601String(),
      'created_at': createdAt?.toIso8601String(),
    };
  }
}
