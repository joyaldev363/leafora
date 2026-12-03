import '../entities/care_task_entity.dart';
import '../entities/home_plant_entity.dart';

/// Contract defining data operations for the Home feature.
abstract interface class HomeRepository {
  /// Fetches scheduled care tasks due today.
  Future<List<CareTaskEntity>> getTodayCareTasks();

  /// Fetches plants in the user's garden for the home screen gallery.
  Future<List<HomePlantEntity>> getMyPlants();

  /// Updates a specific care task status to completed.
  Future<void> completeCareTask(String taskId, bool isCompleted);
}
