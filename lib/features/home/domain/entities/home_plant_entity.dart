import 'package:flutter/foundation.dart';

/// Represents a plant belonging to the user's garden shown on the home dashboard.
@immutable
class HomePlantEntity {
  const HomePlantEntity({
    required this.id,
    required this.name,
    required this.species,
    required this.healthStatus,
    this.imageUrl,
    this.lastWatered,
  });

  /// Unique plant identifier.
  final String id;

  /// Custom plant name given by the user (e.g. 'Monstera').
  final String name;

  /// Botanical or common species name (e.g. 'Monstera deliciosa').
  final String species;

  /// Health status indicator (e.g., 'Healthy', 'Needs water', 'Low light').
  final String healthStatus;

  /// Plant display image URL or asset path.
  final String? imageUrl;

  /// Timestamp of the last watering action.
  final DateTime? lastWatered;

  bool get isHealthy =>
      healthStatus.toLowerCase().contains('healthy') ||
      healthStatus.toLowerCase().contains('thriving');

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HomePlantEntity &&
        other.id == id &&
        other.name == name &&
        other.species == species &&
        other.healthStatus == healthStatus &&
        other.imageUrl == imageUrl &&
        other.lastWatered == lastWatered;
  }

  @override
  int get hashCode => Object.hash(
        id,
        name,
        species,
        healthStatus,
        imageUrl,
        lastWatered,
      );
}
