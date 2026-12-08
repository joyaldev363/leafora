import '../../domain/entities/plant_entity.dart';
import '../../domain/repositories/plant_repository.dart';
import '../datasources/plant_remote_datasource.dart';
import '../models/plant_model.dart';

/// Implementation of [PlantRepository].
class PlantRepositoryImpl implements PlantRepository {
  const PlantRepositoryImpl(this._remoteDataSource);

  final PlantRemoteDataSource _remoteDataSource;

  @override
  Future<List<PlantEntity>> getPlants({String? category}) async {
    return _remoteDataSource.getPlants(category: category);
  }

  @override
  Future<PlantEntity?> getPlantDetails(String id) async {
    return _remoteDataSource.getPlantDetails(id);
  }

  @override
  Future<PlantEntity> addPlant(PlantEntity plant) async {
    final model = PlantModel.fromEntity(plant);
    return _remoteDataSource.addPlant(model);
  }

  @override
  Future<PlantEntity> updatePlant(PlantEntity plant) async {
    final model = PlantModel.fromEntity(plant);
    return _remoteDataSource.updatePlant(model);
  }

  @override
  Future<void> deletePlant(String id) async {
    return _remoteDataSource.deletePlant(id);
  }
}
