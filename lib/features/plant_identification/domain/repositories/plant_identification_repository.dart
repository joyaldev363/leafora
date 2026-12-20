import '../entities/plant_identification_entity.dart';

/// Contract defining plant identification operations.
abstract interface class PlantIdentificationRepository {
  /// Analyzes a plant image file and returns recognition results.
  Future<PlantIdentificationEntity> identifyPlant({required String imagePath});
}
