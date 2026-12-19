import '../../domain/entities/plant_identification_entity.dart';

/// Data model representing identification responses with JSON serialization.
class PlantIdentificationModel extends PlantIdentificationEntity {
  const PlantIdentificationModel({
    required super.plantName,
    required super.commonName,
    required super.matchPercentage,
    required super.characteristics,
    super.scientificName,
    super.careSuggestions,
  });

  factory PlantIdentificationModel.fromJson(Map<String, dynamic> json) {
    return PlantIdentificationModel(
      plantName: json['plant_name'] as String? ?? 'Unknown Plant',
      commonName: json['common_name'] as String? ?? 'Plant',
      matchPercentage: (json['match_percentage'] as num?)?.toInt() ?? 90,
      characteristics: (json['characteristics'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      scientificName: json['scientific_name'] as String?,
      careSuggestions: json['care_suggestions'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'plant_name': plantName,
      'common_name': commonName,
      'match_percentage': matchPercentage,
      'characteristics': characteristics,
      'scientific_name': scientificName,
      'care_suggestions': careSuggestions,
    };
  }
}
