import '../entities/care_task_entity.dart';
import '../entities/home_plant_entity.dart';
import '../repositories/home_repository.dart';

/// Data bundle containing all information required for the Home dashboard.
class HomeDashboardData {
  const HomeDashboardData({
    required this.careTasks,
    required this.plants,
  });

  final List<CareTaskEntity> careTasks;
  final List<HomePlantEntity> plants;
}

/// Use case that retrieves all initial data required for the Home dashboard.
class GetHomeDashboardUseCase {
  const GetHomeDashboardUseCase(this._repository);

  final HomeRepository _repository;

  Future<HomeDashboardData> call() async {
    final tasksFuture = _repository.getTodayCareTasks();
    final plantsFuture = _repository.getMyPlants();

    final results = await Future.wait([tasksFuture, plantsFuture]);

    return HomeDashboardData(
      careTasks: results[0] as List<CareTaskEntity>,
      plants: results[1] as List<HomePlantEntity>,
    );
  }
}
