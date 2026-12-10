import '../entities/plant_entity.dart';
import '../repositories/plant_repository.dart';

/// Use case retrieving details of a single plant by its unique identifier.
class GetPlantDetailsUseCase {
  const GetPlantDetailsUseCase(this._repository);

  final PlantRepository _repository;

  Future<PlantEntity?> call(String id) async {
    return _repository.getPlantDetails(id);
  }
}
