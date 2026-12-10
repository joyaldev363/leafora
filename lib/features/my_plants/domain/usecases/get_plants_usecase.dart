import '../entities/plant_entity.dart';
import '../repositories/plant_repository.dart';

/// Use case retrieving the user's plant collection with optional category filtering.
class GetPlantsUseCase {
  const GetPlantsUseCase(this._repository);

  final PlantRepository _repository;

  Future<List<PlantEntity>> call({String? category}) async {
    return _repository.getPlants(category: category);
  }
}
