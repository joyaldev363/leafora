import '../entities/plant_entity.dart';
import '../repositories/plant_repository.dart';

/// Use case persisting a newly added plant.
class AddPlantUseCase {
  const AddPlantUseCase(this._repository);

  final PlantRepository _repository;

  Future<PlantEntity> call(PlantEntity plant) async {
    return _repository.addPlant(plant);
  }
}
