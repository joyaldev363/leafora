import '../../domain/entities/care_task_entity.dart';
import '../../domain/entities/home_plant_entity.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_datasource.dart';

/// Implementation of [HomeRepository] providing data to use cases.
class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._remoteDataSource);

  final HomeRemoteDataSource _remoteDataSource;

  @override
  Future<List<CareTaskEntity>> getTodayCareTasks() async {
    return _remoteDataSource.getTodayCareTasks();
  }

  @override
  Future<List<HomePlantEntity>> getMyPlants() async {
    return _remoteDataSource.getMyPlants();
  }

  @override
  Future<void> completeCareTask(String taskId, bool isCompleted) async {
    return _remoteDataSource.completeCareTask(taskId, isCompleted);
  }
}
