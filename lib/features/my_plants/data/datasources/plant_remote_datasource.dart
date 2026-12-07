import 'package:flutter/foundation.dart';
import '../../../../services/supabase_service.dart';
import '../models/plant_model.dart';

/// Contract for plant collection remote operations.
abstract interface class PlantRemoteDataSource {
  Future<List<PlantModel>> getPlants({String? category});
  Future<PlantModel?> getPlantDetails(String id);
  Future<PlantModel> addPlant(PlantModel plant);
  Future<PlantModel> updatePlant(PlantModel plant);
  Future<void> deletePlant(String id);
}

/// Implementation of [PlantRemoteDataSource] with Supabase integration
/// and in-memory fallback for local development.
class PlantRemoteDataSourceImpl implements PlantRemoteDataSource {
  PlantRemoteDataSourceImpl();

  // In-memory collection supporting local testing prior to database migration
  static final List<PlantModel> _localPlantStore = [
    PlantModel(
      id: 'plant_1',
      plantName: 'Monstera',
      scientificName: 'Monstera deliciosa',
      nickname: 'Swiss Beauty',
      location: 'Living Room',
      category: 'Indoor',
      healthStatus: 'Healthy',
      wateringFrequency: 'Every 7 days',
      sunlightPreference: 'Bright, indirect',
      fertilizerFrequency: 'Every 30 days',
      createdAt: DateTime.now().subtract(const Duration(days: 45)),
    ),
    PlantModel(
      id: 'plant_2',
      plantName: 'Peace Lily',
      scientificName: 'Spathiphyllum wallisii',
      nickname: 'Serenity',
      location: 'Bedroom',
      category: 'Indoor',
      healthStatus: 'Needs water',
      wateringFrequency: 'Every 5 days',
      sunlightPreference: 'Low to medium',
      fertilizerFrequency: 'Every 45 days',
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
    ),
    PlantModel(
      id: 'plant_3',
      plantName: 'Snake Plant',
      scientificName: 'Dracaena trifasciata',
      nickname: 'Zeylanica',
      location: 'Office',
      category: 'Low Maintenance',
      healthStatus: 'Healthy',
      wateringFrequency: 'Every 14 days',
      sunlightPreference: 'Any light',
      fertilizerFrequency: 'Every 60 days',
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
    ),
    PlantModel(
      id: 'plant_4',
      plantName: 'Pothos',
      scientificName: 'Epipremnum aureum',
      nickname: 'Golden Ivy',
      location: 'Balcony',
      category: 'Indoor',
      healthStatus: 'Healthy',
      wateringFrequency: 'Every 7 days',
      sunlightPreference: 'Bright, indirect',
      fertilizerFrequency: 'Every 30 days',
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
    ),
    PlantModel(
      id: 'plant_5',
      plantName: 'Aloe Vera',
      scientificName: 'Aloe barbadensis Miller',
      nickname: 'Healer',
      location: 'Kitchen',
      category: 'Low Maintenance',
      healthStatus: 'Healthy',
      wateringFrequency: 'Every 14 days',
      sunlightPreference: 'Direct sunlight',
      fertilizerFrequency: 'Every 90 days',
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    PlantModel(
      id: 'plant_6',
      plantName: 'Rubber Plant',
      scientificName: 'Ficus elastica',
      nickname: 'Burgundy',
      location: 'Living Room',
      category: 'Indoor',
      healthStatus: 'Healthy',
      wateringFrequency: 'Every 7 days',
      sunlightPreference: 'Bright, filtered',
      fertilizerFrequency: 'Every 30 days',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  bool get _isSupabaseConfigured => SupabaseService.instance.isInitialized;

  @override
  Future<List<PlantModel>> getPlants({String? category}) async {
    if (_isSupabaseConfigured) {
      try {
        final client = SupabaseService.instance.client;
        var query = client.from('plants').select();
        if (category != null && category != 'All') {
          query = query.eq('category', category);
        }
        final response = await query.order('created_at', ascending: false);
        if (response.isNotEmpty) {
          return (response as List)
              .map((row) => PlantModel.fromJson(row as Map<String, dynamic>))
              .toList();
        }
      } catch (e) {
        debugPrint('PlantRemoteDataSource: Supabase query fallback: $e');
      }
    }

    // Local fallback
    if (category == null || category == 'All') {
      return List.unmodifiable(_localPlantStore);
    }
    return _localPlantStore
        .where((p) => p.category.toLowerCase() == category.toLowerCase())
        .toList();
  }

  @override
  Future<PlantModel?> getPlantDetails(String id) async {
    if (_isSupabaseConfigured) {
      try {
        final client = SupabaseService.instance.client;
        final response =
            await client.from('plants').select().eq('id', id).maybeSingle();
        if (response != null) {
          return PlantModel.fromJson(response);
        }
      } catch (e) {
        debugPrint('PlantRemoteDataSource: Supabase single query fallback: $e');
      }
    }

    try {
      return _localPlantStore.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<PlantModel> addPlant(PlantModel plant) async {
    if (_isSupabaseConfigured) {
      try {
        final client = SupabaseService.instance.client;
        final response =
            await client.from('plants').insert(plant.toJson()).select().single();
        final created = PlantModel.fromJson(response);
        _localPlantStore.insert(0, created);
        return created;
      } catch (e) {
        debugPrint('PlantRemoteDataSource: Supabase insert fallback: $e');
      }
    }

    // Generate local ID if needed
    final newId = plant.id.isEmpty
        ? 'plant_${DateTime.now().millisecondsSinceEpoch}'
        : plant.id;
    final saved = PlantModel(
      id: newId,
      plantName: plant.plantName,
      scientificName: plant.scientificName,
      nickname: plant.nickname,
      imageUrl: plant.imageUrl,
      location: plant.location,
      category: plant.category,
      healthStatus: plant.healthStatus,
      wateringFrequency: plant.wateringFrequency,
      sunlightPreference: plant.sunlightPreference,
      fertilizerFrequency: plant.fertilizerFrequency,
      createdAt: DateTime.now(),
    );
    _localPlantStore.insert(0, saved);
    return saved;
  }

  @override
  Future<PlantModel> updatePlant(PlantModel plant) async {
    if (_isSupabaseConfigured) {
      try {
        final client = SupabaseService.instance.client;
        final response = await client
            .from('plants')
            .update(plant.toJson())
            .eq('id', plant.id)
            .select()
            .single();
        final updated = PlantModel.fromJson(response);
        final index = _localPlantStore.indexWhere((p) => p.id == plant.id);
        if (index != -1) _localPlantStore[index] = updated;
        return updated;
      } catch (e) {
        debugPrint('PlantRemoteDataSource: Supabase update fallback: $e');
      }
    }

    final index = _localPlantStore.indexWhere((p) => p.id == plant.id);
    if (index != -1) {
      _localPlantStore[index] = plant;
    }
    return plant;
  }

  @override
  Future<void> deletePlant(String id) async {
    if (_isSupabaseConfigured) {
      try {
        final client = SupabaseService.instance.client;
        await client.from('plants').delete().eq('id', id);
      } catch (e) {
        debugPrint('PlantRemoteDataSource: Supabase delete fallback: $e');
      }
    }

    _localPlantStore.removeWhere((p) => p.id == id);
  }
}
