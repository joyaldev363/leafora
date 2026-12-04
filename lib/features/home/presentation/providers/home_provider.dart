import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/home_remote_datasource.dart';
import '../../data/repositories/home_repository_impl.dart';
import '../../domain/entities/care_task_entity.dart';
import '../../domain/entities/home_plant_entity.dart';
import '../../domain/repositories/home_repository.dart';
import '../../domain/usecases/complete_care_task_usecase.dart';
import '../../domain/usecases/get_home_dashboard_usecase.dart';

/// Immutable state container for the Home dashboard.
class HomeState {
  const HomeState({
    this.isLoading = false,
    this.isRefreshing = false,
    this.careTasks = const [],
    this.plants = const [],
    this.errorMessage,
  });

  final bool isLoading;
  final bool isRefreshing;
  final List<CareTaskEntity> careTasks;
  final List<HomePlantEntity> plants;
  final String? errorMessage;

  /// Counts how many tasks remain incomplete today.
  int get pendingTasksCount =>
      careTasks.where((task) => !task.isCompleted).length;

  HomeState copyWith({
    bool? isLoading,
    bool? isRefreshing,
    List<CareTaskEntity>? careTasks,
    List<HomePlantEntity>? plants,
    String? errorMessage,
    bool clearError = false,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      careTasks: careTasks ?? this.careTasks,
      plants: plants ?? this.plants,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

/// StateNotifier coordinating Home dashboard state and task completions.
class HomeNotifier extends StateNotifier<HomeState> {
  HomeNotifier(
    this._getDashboardUseCase,
    this._completeTaskUseCase,
  ) : super(const HomeState()) {
    loadDashboard();
  }

  final GetHomeDashboardUseCase _getDashboardUseCase;
  final CompleteCareTaskUseCase _completeTaskUseCase;

  /// Loads initial dashboard plants and tasks.
  Future<void> loadDashboard() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final data = await _getDashboardUseCase();
      state = state.copyWith(
        isLoading: false,
        careTasks: data.careTasks,
        plants: data.plants,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Unable to load your garden data: $e',
      );
    }
  }

  /// Pull-to-refresh handler.
  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      final data = await _getDashboardUseCase();
      state = state.copyWith(
        isRefreshing: false,
        careTasks: data.careTasks,
        plants: data.plants,
      );
    } catch (e) {
      state = state.copyWith(
        isRefreshing: false,
        errorMessage: 'Failed to refresh garden data: $e',
      );
    }
  }

  /// Toggles completion status for a specific task.
  Future<void> toggleTaskCompletion(String taskId) async {
    final currentTasks = [...state.careTasks];
    final taskIndex = currentTasks.indexWhere((t) => t.id == taskId);
    if (taskIndex == -1) return;

    final targetTask = currentTasks[taskIndex];
    final updatedCompletion = !targetTask.isCompleted;

    // Optimistic UI update
    currentTasks[taskIndex] = targetTask.copyWith(isCompleted: updatedCompletion);
    state = state.copyWith(careTasks: currentTasks);

    try {
      await _completeTaskUseCase(
        taskId: taskId,
        isCompleted: updatedCompletion,
      );
    } catch (e) {
      // Revert if remote sync fails
      currentTasks[taskIndex] = targetTask;
      state = state.copyWith(
        careTasks: currentTasks,
        errorMessage: 'Failed to update task: $e',
      );
    }
  }
}

// -----------------------------------------------------------------------------
// Riverpod Providers
// -----------------------------------------------------------------------------

final homeRemoteDataSourceProvider = Provider<HomeRemoteDataSource>((ref) {
  return HomeRemoteDataSourceImpl();
});

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  final dataSource = ref.watch(homeRemoteDataSourceProvider);
  return HomeRepositoryImpl(dataSource);
});

final getHomeDashboardUseCaseProvider =
    Provider<GetHomeDashboardUseCase>((ref) {
  final repository = ref.watch(homeRepositoryProvider);
  return GetHomeDashboardUseCase(repository);
});

final completeCareTaskUseCaseProvider =
    Provider<CompleteCareTaskUseCase>((ref) {
  final repository = ref.watch(homeRepositoryProvider);
  return CompleteCareTaskUseCase(repository);
});

final homeNotifierProvider =
    StateNotifierProvider<HomeNotifier, HomeState>((ref) {
  final getDashboard = ref.watch(getHomeDashboardUseCaseProvider);
  final completeTask = ref.watch(completeCareTaskUseCaseProvider);
  return HomeNotifier(getDashboard, completeTask);
});
