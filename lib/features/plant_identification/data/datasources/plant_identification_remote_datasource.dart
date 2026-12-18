import '../models/plant_identification_model.dart';

/// Contract for the remote plant identification data source.
abstract interface class PlantIdentificationRemoteDataSource {
  /// Analyzes an image and returns matching botanical classification.
  Future<PlantIdentificationModel> identifyPlant({required String imagePath});
}

/// Implementation of [PlantIdentificationRemoteDataSource].
class PlantIdentificationRemoteDataSourceImpl
    implements PlantIdentificationRemoteDataSource {
  const PlantIdentificationRemoteDataSourceImpl();

  @override
  Future<PlantIdentificationModel> identifyPlant({
    required String imagePath,
  }) async {
    // Simulates intelligent botanical neural network leaf scan
    await Future<void>.delayed(const Duration(milliseconds: 1400));

    // Realistic identification result matching the design reference specifications
    return const PlantIdentificationModel(
      plantName: 'Monstera deliciosa',
      commonName: 'Monstera',
      scientificName: 'Monstera deliciosa Liebm.',
      matchPercentage: 92,
      characteristics: [
        'Large, glossy green foliage',
        'Distinct natural fenestrations (leaf holes)',
        'Tropical indoor climbing plant',
      ],
      careSuggestions:
          'Prefers bright indirect light and watering once soil top inch is dry.',
    );
  }
}
