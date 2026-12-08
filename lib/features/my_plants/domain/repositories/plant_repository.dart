import '../entities/plant_entity.dart';

/// Contract defining plant management operations.
abstract interface class PlantRepository {
  /// Fetches all plants belonging to the current user.
  Future<List<PlantEntity>> getPlants({String? category});

  /// Retrieves full details for a specific plant by [id].
  Future<PlantEntity?> getPlantDetails(String id);

  /// Inserts a newly added plant.
  Future<PlantEntity> addPlant(PlantEntity plant);

  /// Updates details of an existing plant.
  Future<PlantEntity> updatePlant(PlantEntity plant);

  /// Deletes a plant by [id].
  Future<void> deletePlant(String id);
}
