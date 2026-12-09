import '../repositories/plant_repository.dart';

/// Use case removing a plant from the user's sanctuary.
class DeletePlantUseCase {
  const DeletePlantUseCase(this._repository);

  final PlantRepository _repository;

  Future<void> call(String id) async {
    return _repository.deletePlant(id);
  }
}
