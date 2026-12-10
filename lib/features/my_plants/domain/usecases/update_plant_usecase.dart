import '../entities/plant_entity.dart';
import '../repositories/plant_repository.dart';

/// Use case modifying an existing plant record.
class UpdatePlantUseCase {
  const UpdatePlantUseCase(this._repository);

  final PlantRepository _repository;

  Future<PlantEntity> call(PlantEntity plant) async {
    return _repository.updatePlant(plant);
  }
}
