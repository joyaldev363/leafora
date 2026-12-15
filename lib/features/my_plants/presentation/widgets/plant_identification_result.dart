import 'package:flutter/material.dart';
import '../../../plant_identification/domain/entities/plant_identification_entity.dart';
import '../../../plant_identification/presentation/widgets/identification_result_card.dart';

/// Reusable widget integrating the AI recognition result card into the Add Plant flow.
class PlantIdentificationResult extends StatelessWidget {
  const PlantIdentificationResult({
    super.key,
    required this.result,
  });

  final PlantIdentificationEntity result;

  @override
  Widget build(BuildContext context) {
    return IdentificationResultCard(result: result);
  }
}
