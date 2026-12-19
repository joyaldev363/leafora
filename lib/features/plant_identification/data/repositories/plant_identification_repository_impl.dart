import '../../domain/entities/plant_identification_entity.dart';
import '../../domain/repositories/plant_identification_repository.dart';
import '../datasources/plant_identification_remote_datasource.dart';

/// Implementation of [PlantIdentificationRepository].
class PlantIdentificationRepositoryImpl
    implements PlantIdentificationRepository {
  const PlantIdentificationRepositoryImpl(this._remoteDataSource);

  final PlantIdentificationRemoteDataSource _remoteDataSource;

  @override
  Future<PlantIdentificationEntity> identifyPlant({
    required String imagePath,
  }) async {
    return _remoteDataSource.identifyPlant(imagePath: imagePath);
  }
}
