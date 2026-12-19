import 'package:flutter/foundation.dart';

/// Entity representing the botanical recognition analysis produced by AI.
@immutable
class PlantIdentificationEntity {
  const PlantIdentificationEntity({
    required this.plantName,
    required this.commonName,
    required this.matchPercentage,
    required this.characteristics,
    this.scientificName,
    this.careSuggestions,
  });

  /// Primary botanical identification (e.g. 'Monstera deliciosa').
  final String plantName;

  /// Commonly used name (e.g. 'Monstera', 'Swiss Cheese Plant').
  final String commonName;

  /// Confidence percentage of the visual match (e.g. 92).
  final int matchPercentage;

  /// Notable visual and botanical features.
  final List<String> characteristics;

  /// Optional scientific nomenclature.
  final String? scientificName;

  /// Introductory care recommendations.
  final String? careSuggestions;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PlantIdentificationEntity &&
        other.plantName == plantName &&
        other.commonName == commonName &&
        other.matchPercentage == matchPercentage &&
        listEquals(other.characteristics, characteristics);
  }

  @override
  int get hashCode => Object.hash(
        plantName,
        commonName,
        matchPercentage,
        Object.hashAll(characteristics),
      );
}
