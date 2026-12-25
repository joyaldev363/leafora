import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/storage/local_storage_service.dart';
import '../../data/datasources/profile_remote_datasource.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../../domain/usecases/get_profile_stats_usecase.dart';
import '../../domain/usecases/get_profile_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/update_profile_usecase.dart';
import '../../domain/usecases/upload_profile_image_usecase.dart';

// -----------------------------------------------------------------------------
// Profile State
// -----------------------------------------------------------------------------

class ProfileState {
  const ProfileState({
    this.isLoading = false,
    this.isSaving = false,
    this.isSigningOut = false,
    this.profile,
    this.stats = const ProfileStatsEntity(),
    this.selectedImageFile,
    this.errorMessage,
    this.successMessage,
  });

  final bool isLoading;
  final bool isSaving;
  final bool isSigningOut;
  final ProfileEntity? profile;
  final ProfileStatsEntity stats;
  final File? selectedImageFile;
  final String? errorMessage;
  final String? successMessage;

  ProfileState copyWith({
    bool? isLoading,
    bool? isSaving,
    bool? isSigningOut,
    ProfileEntity? profile,
    ProfileStatsEntity? stats,
    File? selectedImageFile,
    String? errorMessage,
    String? successMessage,
    bool clearError = false,
    bool clearSuccess = false,
    bool clearImage = false,
  }) {
    return ProfileState(
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      isSigningOut: isSigningOut ?? this.isSigningOut,
      profile: profile ?? this.profile,
      stats: stats ?? this.stats,
      selectedImageFile:
          clearImage ? null : (selectedImageFile ?? this.selectedImageFile),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      successMessage:
          clearSuccess ? null : (successMessage ?? this.successMessage),
    );
  }
}

// -----------------------------------------------------------------------------
// Profile Notifier
// -----------------------------------------------------------------------------

class ProfileNotifier extends StateNotifier<ProfileState> {
  ProfileNotifier({
    required this.getProfileUseCase,
    required this.updateProfileUseCase,
    required this.uploadProfileImageUseCase,
    required this.getProfileStatsUseCase,
    required this.logoutUseCase,
  }) : super(const ProfileState()) {
    loadProfile();
  }

  final GetProfileUseCase getProfileUseCase;
  final UpdateProfileUseCase updateProfileUseCase;
  final UploadProfileImageUseCase uploadProfileImageUseCase;
  final GetProfileStatsUseCase getProfileStatsUseCase;
  final LogoutUseCase logoutUseCase;

  Future<void> loadProfile() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final results = await Future.wait([
        getProfileUseCase(),
        getProfileStatsUseCase(),
      ]);

      state = state.copyWith(
        isLoading: false,
        profile: results[0] as ProfileEntity,
        stats: results[1] as ProfileStatsEntity,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Unable to load profile: $e',
      );
    }
  }

  void setSelectedImage(File file) {
    state = state.copyWith(selectedImageFile: file, clearError: true);
  }

  Future<bool> saveProfileChanges({
    required String fullName,
    required String email,
    required String bio,
    required String timezone,
  }) async {
    if (state.profile == null) return false;

    state = state.copyWith(isSaving: true, clearError: true, clearSuccess: true);

    try {
      String? updatedAvatarUrl = state.profile!.avatarUrl;

      // Upload newly picked image if selected
      if (state.selectedImageFile != null) {
        updatedAvatarUrl =
            await uploadProfileImageUseCase(state.selectedImageFile!);
      }

      final updatedProfile = state.profile!.copyWith(
        fullName: fullName.trim(),
        email: email.trim(),
        bio: bio.trim(),
        timezone: timezone.trim(),
        avatarUrl: updatedAvatarUrl,
        updatedAt: DateTime.now(),
      );

      final saved = await updateProfileUseCase(updatedProfile);

      state = state.copyWith(
        isSaving: false,
        profile: saved,
        clearImage: true,
        successMessage: 'Profile updated successfully!',
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isSaving: false,
        errorMessage: 'Failed to update profile: $e',
      );
      return false;
    }
  }

  Future<bool> signOut() async {
    if (state.isSigningOut) return false;
    state = state.copyWith(isSigningOut: true, clearError: true);

    try {
      await logoutUseCase();
      state = state.copyWith(isSigningOut: false);
      return true;
    } catch (e) {
      state = state.copyWith(
        isSigningOut: false,
        errorMessage: 'Error during sign out: $e',
      );
      return false;
    }
  }

  void clearMessages() {
    state = state.copyWith(clearError: true, clearSuccess: true);
  }

  Future<void> refresh() => loadProfile();
}

// -----------------------------------------------------------------------------
// Notification Settings Notifier
// -----------------------------------------------------------------------------

class NotificationSettingsState {
  const NotificationSettingsState({
    this.wateringReminders = true,
    this.sunlightReminders = true,
    this.fertilizerReminders = true,
    this.generalCare = false,
  });

  final bool wateringReminders;
  final bool sunlightReminders;
  final bool fertilizerReminders;
  final bool generalCare;

  NotificationSettingsState copyWith({
    bool? wateringReminders,
    bool? sunlightReminders,
    bool? fertilizerReminders,
    bool? generalCare,
  }) {
    return NotificationSettingsState(
      wateringReminders: wateringReminders ?? this.wateringReminders,
      sunlightReminders: sunlightReminders ?? this.sunlightReminders,
      fertilizerReminders: fertilizerReminders ?? this.fertilizerReminders,
      generalCare: generalCare ?? this.generalCare,
    );
  }
}

class NotificationSettingsNotifier
    extends StateNotifier<NotificationSettingsState> {
  NotificationSettingsNotifier(this._storage)
      : super(const NotificationSettingsState()) {
    _load();
  }

  final LocalStorageService _storage;
  static const String _boxKey = 'notification_settings';

  void _load() {
    try {
      final data = _storage.get<Map<dynamic, dynamic>>(
        AppConstants.settingsBox,
        _boxKey,
      );
      if (data != null) {
        state = NotificationSettingsState(
          wateringReminders: data['watering'] as bool? ?? true,
          sunlightReminders: data['sunlight'] as bool? ?? true,
          fertilizerReminders: data['fertilizer'] as bool? ?? true,
          generalCare: data['general'] as bool? ?? false,
        );
      }
    } catch (_) {}
  }

  void toggleWatering(bool val) {
    state = state.copyWith(wateringReminders: val);
    _persist();
  }

  void toggleSunlight(bool val) {
    state = state.copyWith(sunlightReminders: val);
    _persist();
  }

  void toggleFertilizer(bool val) {
    state = state.copyWith(fertilizerReminders: val);
    _persist();
  }

  void toggleGeneral(bool val) {
    state = state.copyWith(generalCare: val);
    _persist();
  }

  Future<void> _persist() async {
    try {
      await _storage.put(
        AppConstants.settingsBox,
        _boxKey,
        {
          'watering': state.wateringReminders,
          'sunlight': state.sunlightReminders,
          'fertilizer': state.fertilizerReminders,
          'general': state.generalCare,
        },
      );
    } catch (_) {}
  }
}

// -----------------------------------------------------------------------------
// Plant Care Preferences Notifier
// -----------------------------------------------------------------------------

class PlantCarePreferencesState {
  const PlantCarePreferencesState({
    this.selectedCategories = const {
      'Indoor Plants',
      'Succulents',
      'Low Maintenance'
    },
    this.experienceLevel = 'Beginner',
  });

  final Set<String> selectedCategories;
  final String experienceLevel;

  PlantCarePreferencesState copyWith({
    Set<String>? selectedCategories,
    String? experienceLevel,
  }) {
    return PlantCarePreferencesState(
      selectedCategories: selectedCategories ?? this.selectedCategories,
      experienceLevel: experienceLevel ?? this.experienceLevel,
    );
  }
}

class PlantCarePreferencesNotifier
    extends StateNotifier<PlantCarePreferencesState> {
  PlantCarePreferencesNotifier(this._storage)
      : super(const PlantCarePreferencesState()) {
    _load();
  }

  final LocalStorageService _storage;
  static const String _boxKey = 'plant_care_preferences';

  void _load() {
    try {
      final data = _storage.get<Map<dynamic, dynamic>>(
        AppConstants.settingsBox,
        _boxKey,
      );
      if (data != null) {
        final rawCats = data['categories'] as List<dynamic>? ?? [];
        state = PlantCarePreferencesState(
          selectedCategories: rawCats.map((e) => e.toString()).toSet(),
          experienceLevel: data['level'] as String? ?? 'Beginner',
        );
      }
    } catch (_) {}
  }

  void toggleCategory(String category) {
    final updated = Set<String>.from(state.selectedCategories);
    if (updated.contains(category)) {
      if (updated.length > 1) {
        updated.remove(category);
      }
    } else {
      updated.add(category);
    }
    state = state.copyWith(selectedCategories: updated);
    _persist();
  }

  void setExperienceLevel(String level) {
    state = state.copyWith(experienceLevel: level);
    _persist();
  }

  Future<void> _persist() async {
    try {
      await _storage.put(
        AppConstants.settingsBox,
        _boxKey,
        {
          'categories': state.selectedCategories.toList(),
          'level': state.experienceLevel,
        },
      );
    } catch (_) {}
  }
}

// -----------------------------------------------------------------------------
// Providers
// -----------------------------------------------------------------------------

final profileRemoteDataSourceProvider =
    Provider<ProfileRemoteDataSource>((ref) {
  return ProfileRemoteDataSourceImpl();
});

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  final dataSource = ref.watch(profileRemoteDataSourceProvider);
  return ProfileRepositoryImpl(dataSource);
});

final getProfileUseCaseProvider = Provider<GetProfileUseCase>((ref) {
  final repo = ref.watch(profileRepositoryProvider);
  return GetProfileUseCase(repo);
});

final updateProfileUseCaseProvider = Provider<UpdateProfileUseCase>((ref) {
  final repo = ref.watch(profileRepositoryProvider);
  return UpdateProfileUseCase(repo);
});

final uploadProfileImageUseCaseProvider =
    Provider<UploadProfileImageUseCase>((ref) {
  final repo = ref.watch(profileRepositoryProvider);
  return UploadProfileImageUseCase(repo);
});

final getProfileStatsUseCaseProvider = Provider<GetProfileStatsUseCase>((ref) {
  final repo = ref.watch(profileRepositoryProvider);
  return GetProfileStatsUseCase(repo);
});

final logoutUseCaseProvider = Provider<LogoutUseCase>((ref) {
  final repo = ref.watch(profileRepositoryProvider);
  return LogoutUseCase(repo);
});

final profileNotifierProvider =
    StateNotifierProvider<ProfileNotifier, ProfileState>((ref) {
  return ProfileNotifier(
    getProfileUseCase: ref.watch(getProfileUseCaseProvider),
    updateProfileUseCase: ref.watch(updateProfileUseCaseProvider),
    uploadProfileImageUseCase: ref.watch(uploadProfileImageUseCaseProvider),
    getProfileStatsUseCase: ref.watch(getProfileStatsUseCaseProvider),
    logoutUseCase: ref.watch(logoutUseCaseProvider),
  );
});

final notificationSettingsProvider = StateNotifierProvider<
    NotificationSettingsNotifier, NotificationSettingsState>((ref) {
  return NotificationSettingsNotifier(LocalStorageServiceImpl());
});

final plantCarePreferencesProvider = StateNotifierProvider<
    PlantCarePreferencesNotifier, PlantCarePreferencesState>((ref) {
  return PlantCarePreferencesNotifier(LocalStorageServiceImpl());
});
