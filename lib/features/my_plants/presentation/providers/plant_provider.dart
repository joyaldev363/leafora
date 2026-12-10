import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../services/image_storage_service.dart';
import '../../../plant_identification/domain/entities/plant_identification_entity.dart';
import '../../data/datasources/plant_remote_datasource.dart';
import '../../data/repositories/plant_repository_impl.dart';
import '../../domain/entities/plant_entity.dart';
import '../../domain/repositories/plant_repository.dart';
import '../../domain/usecases/add_plant_usecase.dart';
import '../../domain/usecases/delete_plant_usecase.dart';
import '../../domain/usecases/get_plant_details_usecase.dart';
import '../../domain/usecases/get_plants_usecase.dart';
import '../../domain/usecases/update_plant_usecase.dart';

// -----------------------------------------------------------------------------
// Plant List State & Notifier
// -----------------------------------------------------------------------------

class PlantListState {
  const PlantListState({
    this.plants = const [],
    this.selectedCategory = 'All',
    this.searchQuery = '',
    this.isLoading = false,
    this.errorMessage,
  });

  final List<PlantEntity> plants;
  final String selectedCategory;
  final String searchQuery;
  final bool isLoading;
  final String? errorMessage;

  /// Returns plants matching active category filter and search query.
  List<PlantEntity> get visiblePlants {
    return plants.where((plant) {
      final matchesCategory = selectedCategory == 'All' ||
          plant.category.toLowerCase() == selectedCategory.toLowerCase();
      final matchesQuery = searchQuery.trim().isEmpty ||
          plant.plantName
              .toLowerCase()
              .contains(searchQuery.trim().toLowerCase()) ||
          (plant.nickname
                  ?.toLowerCase()
                  .contains(searchQuery.trim().toLowerCase()) ??
              false);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  PlantListState copyWith({
    List<PlantEntity>? plants,
    String? selectedCategory,
    String? searchQuery,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return PlantListState(
      plants: plants ?? this.plants,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class PlantListNotifier extends StateNotifier<PlantListState> {
  PlantListNotifier(this._getPlantsUseCase, this._deletePlantUseCase)
      : super(const PlantListState()) {
    loadPlants();
  }

  final GetPlantsUseCase _getPlantsUseCase;
  final DeletePlantUseCase _deletePlantUseCase;

  Future<void> loadPlants() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final list = await _getPlantsUseCase();
      state = state.copyWith(
        isLoading: false,
        plants: list,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Unable to load plants: $e',
      );
    }
  }

  void selectCategory(String category) {
    state = state.copyWith(selectedCategory: category);
  }

  void updateSearch(String query) {
    state = state.copyWith(searchQuery: query);
  }

  Future<void> deletePlant(String id) async {
    try {
      await _deletePlantUseCase(id);
      final updated = state.plants.where((p) => p.id != id).toList();
      state = state.copyWith(plants: updated);
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to delete plant: $e');
    }
  }

  Future<void> refresh() => loadPlants();
}

// -----------------------------------------------------------------------------
// Add Plant Workflow State & Notifier (3 Steps)
// -----------------------------------------------------------------------------

class AddPlantWorkflowState {
  const AddPlantWorkflowState({
    this.photoPath,
    this.photoBytes,
    this.identifiedResult,
    this.plantName = '',
    this.scientificName = '',
    this.nickname = '',
    this.location = 'Living Room',
    this.category = 'Indoor',
    this.wateringFrequency = 'Every 7 days',
    this.sunlightPreference = 'Bright, indirect',
    this.fertilizerFrequency = 'Every 30 days',
    this.isSaving = false,
    this.errorMessage,
  });

  final String? photoPath;
  final Uint8List? photoBytes;
  final PlantIdentificationEntity? identifiedResult;
  final String plantName;
  final String scientificName;
  final String nickname;
  final String location;
  final String category;
  final String wateringFrequency;
  final String sunlightPreference;
  final String fertilizerFrequency;
  final bool isSaving;
  final String? errorMessage;

  bool get hasPhoto => photoPath != null || photoBytes != null;

  AddPlantWorkflowState copyWith({
    String? photoPath,
    Uint8List? photoBytes,
    PlantIdentificationEntity? identifiedResult,
    String? plantName,
    String? scientificName,
    String? nickname,
    String? location,
    String? category,
    String? wateringFrequency,
    String? sunlightPreference,
    String? fertilizerFrequency,
    bool? isSaving,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AddPlantWorkflowState(
      photoPath: photoPath ?? this.photoPath,
      photoBytes: photoBytes ?? this.photoBytes,
      identifiedResult: identifiedResult ?? this.identifiedResult,
      plantName: plantName ?? this.plantName,
      scientificName: scientificName ?? this.scientificName,
      nickname: nickname ?? this.nickname,
      location: location ?? this.location,
      category: category ?? this.category,
      wateringFrequency: wateringFrequency ?? this.wateringFrequency,
      sunlightPreference: sunlightPreference ?? this.sunlightPreference,
      fertilizerFrequency: fertilizerFrequency ?? this.fertilizerFrequency,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class AddPlantWorkflowNotifier
    extends StateNotifier<AddPlantWorkflowState> {
  AddPlantWorkflowNotifier(
    this._addPlantUseCase,
    this._ref,
  ) : super(const AddPlantWorkflowState());

  final AddPlantUseCase _addPlantUseCase;
  final Ref _ref;

  void setPhoto({String? path, Uint8List? bytes}) {
    state = state.copyWith(
      photoPath: path,
      photoBytes: bytes,
      clearError: true,
    );
  }

  void setIdentification(PlantIdentificationEntity result) {
    state = state.copyWith(
      identifiedResult: result,
      plantName: result.commonName,
      scientificName: result.scientificName ?? result.plantName,
    );
  }

  void updateForm({
    String? plantName,
    String? nickname,
    String? location,
    String? category,
    String? wateringFrequency,
    String? sunlightPreference,
    String? fertilizerFrequency,
  }) {
    state = state.copyWith(
      plantName: plantName,
      nickname: nickname,
      location: location,
      category: category,
      wateringFrequency: wateringFrequency,
      sunlightPreference: sunlightPreference,
      fertilizerFrequency: fertilizerFrequency,
    );
  }

  Future<PlantEntity?> savePlant() async {
    if (state.plantName.trim().isEmpty) {
      state = state.copyWith(errorMessage: 'Please enter a plant name.');
      return null;
    }

    state = state.copyWith(isSaving: true, clearError: true);

    String? uploadedImageUrl;

    // Optional Supabase Storage upload
    if (state.photoPath != null) {
      try {
        final storage = ImageStorageService();
        final file = File(state.photoPath!);
        if (await file.exists()) {
          final fileName =
              'plant_${DateTime.now().millisecondsSinceEpoch}.jpg';
          final storagePath = 'user_plants/$fileName';
          await storage.uploadFile(file: file, path: storagePath);
          uploadedImageUrl = storage.getPublicUrl(path: storagePath);
        }
      } catch (e) {
        debugPrint('AddPlantWorkflow: Notice - Image storage fallback: $e');
        uploadedImageUrl = state.photoPath;
      }
    }

    try {
      final newPlant = PlantEntity(
        id: '',
        plantName: state.plantName.trim(),
        scientificName: state.scientificName.trim().isNotEmpty
            ? state.scientificName.trim()
            : null,
        nickname:
            state.nickname.trim().isNotEmpty ? state.nickname.trim() : null,
        imageUrl: uploadedImageUrl,
        location: state.location,
        category: state.category,
        wateringFrequency: state.wateringFrequency,
        sunlightPreference: state.sunlightPreference,
        fertilizerFrequency: state.fertilizerFrequency,
        healthStatus: 'Healthy',
        createdAt: DateTime.now(),
      );

      final created = await _addPlantUseCase(newPlant);
      state = state.copyWith(isSaving: false);

      // Trigger list refresh
      _ref.read(plantListProvider.notifier).loadPlants();

      return created;
    } catch (e) {
      state = state.copyWith(
        isSaving: false,
        errorMessage: 'Failed to save plant: $e',
      );
      return null;
    }
  }

  void reset() {
    state = const AddPlantWorkflowState();
  }
}

// -----------------------------------------------------------------------------
// Providers
// -----------------------------------------------------------------------------

final plantRemoteDataSourceProvider = Provider<PlantRemoteDataSource>((ref) {
  return PlantRemoteDataSourceImpl();
});

final plantRepositoryProvider = Provider<PlantRepository>((ref) {
  final dataSource = ref.watch(plantRemoteDataSourceProvider);
  return PlantRepositoryImpl(dataSource);
});

final getPlantsUseCaseProvider = Provider<GetPlantsUseCase>((ref) {
  final repository = ref.watch(plantRepositoryProvider);
  return GetPlantsUseCase(repository);
});

final getPlantDetailsUseCaseProvider = Provider<GetPlantDetailsUseCase>((ref) {
  final repository = ref.watch(plantRepositoryProvider);
  return GetPlantDetailsUseCase(repository);
});

final addPlantUseCaseProvider = Provider<AddPlantUseCase>((ref) {
  final repository = ref.watch(plantRepositoryProvider);
  return AddPlantUseCase(repository);
});

final updatePlantUseCaseProvider = Provider<UpdatePlantUseCase>((ref) {
  final repository = ref.watch(plantRepositoryProvider);
  return UpdatePlantUseCase(repository);
});

final deletePlantUseCaseProvider = Provider<DeletePlantUseCase>((ref) {
  final repository = ref.watch(plantRepositoryProvider);
  return DeletePlantUseCase(repository);
});

final plantListProvider =
    StateNotifierProvider<PlantListNotifier, PlantListState>((ref) {
  final getPlants = ref.watch(getPlantsUseCaseProvider);
  final deletePlant = ref.watch(deletePlantUseCaseProvider);
  return PlantListNotifier(getPlants, deletePlant);
});

final addPlantWorkflowProvider =
    StateNotifierProvider<AddPlantWorkflowNotifier, AddPlantWorkflowState>((ref) {
  final addPlant = ref.watch(addPlantUseCaseProvider);
  return AddPlantWorkflowNotifier(addPlant, ref);
});

final plantDetailsProvider =
    FutureProvider.family<PlantEntity?, String>((ref, plantId) async {
  final useCase = ref.watch(getPlantDetailsUseCaseProvider);
  return useCase(plantId);
});
