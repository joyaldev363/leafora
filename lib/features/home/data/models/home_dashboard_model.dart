import '../../domain/entities/care_task_entity.dart';
import '../../domain/entities/home_plant_entity.dart';

/// Data model representing a care task with JSON serialization.
class CareTaskModel extends CareTaskEntity {
  const CareTaskModel({
    required super.id,
    required super.plantName,
    required super.taskType,
    required super.description,
    super.isCompleted = false,
    super.dueDate,
    super.plantThumbnail,
  });

  factory CareTaskModel.fromJson(Map<String, dynamic> json) {
    return CareTaskModel(
      id: json['id'] as String,
      plantName: json['plant_name'] as String? ?? 'Plant',
      taskType: json['task_type'] as String? ?? 'watering',
      description: json['description'] as String? ?? '',
      isCompleted: json['is_completed'] as bool? ?? false,
      dueDate: json['due_date'] != null
          ? DateTime.tryParse(json['due_date'] as String)
          : null,
      plantThumbnail: json['plant_thumbnail'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'plant_name': plantName,
      'task_type': taskType,
      'description': description,
      'is_completed': isCompleted,
      'due_date': dueDate?.toIso8601String(),
      'plant_thumbnail': plantThumbnail,
    };
  }
}

/// Data model representing a plant in the garden with JSON serialization.
class HomePlantModel extends HomePlantEntity {
  const HomePlantModel({
    required super.id,
    required super.name,
    required super.species,
    required super.healthStatus,
    super.imageUrl,
    super.lastWatered,
  });

  factory HomePlantModel.fromJson(Map<String, dynamic> json) {
    return HomePlantModel(
      id: json['id'] as String,
      name: json['name'] as String? ?? 'Plant',
      species: json['species'] as String? ?? 'Botanical',
      healthStatus: json['health_status'] as String? ?? 'Healthy',
      imageUrl: json['image_url'] as String?,
      lastWatered: json['last_watered'] != null
          ? DateTime.tryParse(json['last_watered'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'species': species,
      'health_status': healthStatus,
      'image_url': imageUrl,
      'last_watered': lastWatered?.toIso8601String(),
    };
  }
}
