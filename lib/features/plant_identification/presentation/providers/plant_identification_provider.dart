import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/plant_identification_remote_datasource.dart';
import '../../data/repositories/plant_identification_repository_impl.dart';
import '../../domain/entities/plant_identification_entity.dart';
import '../../domain/repositories/plant_identification_repository.dart';
import '../../domain/usecases/identify_plant_usecase.dart';

/// State of the AI plant identification analysis.
class PlantIdentificationState {
  const PlantIdentificationState({
    this.isLoading = false,
    this.result,
    this.errorMessage,
  });

  final bool isLoading;
  final PlantIdentificationEntity? result;
  final String? errorMessage;

  PlantIdentificationState copyWith({
    bool? isLoading,
    PlantIdentificationEntity? result,
    String? errorMessage,
    bool clearResult = false,
    bool clearError = false,
  }) {
    return PlantIdentificationState(
      isLoading: isLoading ?? this.isLoading,
      result: clearResult ? null : (result ?? this.result),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

/// StateNotifier handling leaf photo analysis.
class PlantIdentificationNotifier
    extends StateNotifier<PlantIdentificationState> {
  PlantIdentificationNotifier(this._identifyUseCase)
      : super(const PlantIdentificationState());

  final IdentifyPlantUseCase _identifyUseCase;

  Future<bool> analyzeImage(String imagePath) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final identification = await _identifyUseCase(imagePath: imagePath);
      state = state.copyWith(
        isLoading: false,
        result: identification,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Unable to identify plant image: $e',
      );
      return false;
    }
  }

  void reset() {
    state = const PlantIdentificationState();
  }
}

// -----------------------------------------------------------------------------
// Providers
// -----------------------------------------------------------------------------

final plantIdentificationDataSourceProvider =
    Provider<PlantIdentificationRemoteDataSource>((ref) {
  return const PlantIdentificationRemoteDataSourceImpl();
});

final plantIdentificationRepositoryProvider =
    Provider<PlantIdentificationRepository>((ref) {
  final dataSource = ref.watch(plantIdentificationDataSourceProvider);
  return PlantIdentificationRepositoryImpl(dataSource);
});

final identifyPlantUseCaseProvider = Provider<IdentifyPlantUseCase>((ref) {
  final repository = ref.watch(plantIdentificationRepositoryProvider);
  return IdentifyPlantUseCase(repository);
});

final plantIdentificationProvider = StateNotifierProvider<
    PlantIdentificationNotifier, PlantIdentificationState>((ref) {
  final useCase = ref.watch(identifyPlantUseCaseProvider);
  return PlantIdentificationNotifier(useCase);
});
