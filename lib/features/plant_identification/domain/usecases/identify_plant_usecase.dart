import '../entities/plant_identification_entity.dart';
import '../repositories/plant_identification_repository.dart';

/// Use case analyzing an uploaded plant image for botanical identification.
class IdentifyPlantUseCase {
  const IdentifyPlantUseCase(this._repository);

  final PlantIdentificationRepository _repository;

  Future<PlantIdentificationEntity> call({required String imagePath}) async {
    return _repository.identifyPlant(imagePath: imagePath);
  }
}
