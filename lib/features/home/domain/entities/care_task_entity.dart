import 'package:flutter/foundation.dart';

/// Represents a scheduled plant care action for today's care checklist.
@immutable
class CareTaskEntity {
  const CareTaskEntity({
    required this.id,
    required this.plantName,
    required this.taskType,
    required this.description,
    this.isCompleted = false,
    this.dueDate,
    this.plantThumbnail,
  });

  /// Unique task identifier.
  final String id;

  /// The name of the plant needing care (e.g., 'Monstera').
  final String plantName;

  /// Category of care ('watering', 'sunlight', 'fertilizing', 'misting').
  final String taskType;

  /// Human-readable task description (e.g., 'Water today').
  final String description;

  /// Whether the task has been marked as finished.
  final bool isCompleted;

  /// Optional schedule timestamp.
  final DateTime? dueDate;

  /// Optional thumbnail image path or URL.
  final String? plantThumbnail;

  CareTaskEntity copyWith({
    String? id,
    String? plantName,
    String? taskType,
    String? description,
    bool? isCompleted,
    DateTime? dueDate,
    String? plantThumbnail,
  }) {
    return CareTaskEntity(
      id: id ?? this.id,
      plantName: plantName ?? this.plantName,
      taskType: taskType ?? this.taskType,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      dueDate: dueDate ?? this.dueDate,
      plantThumbnail: plantThumbnail ?? this.plantThumbnail,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CareTaskEntity &&
        other.id == id &&
        other.plantName == plantName &&
        other.taskType == taskType &&
        other.description == description &&
        other.isCompleted == isCompleted &&
        other.dueDate == dueDate &&
        other.plantThumbnail == plantThumbnail;
  }

  @override
  int get hashCode => Object.hash(
        id,
        plantName,
        taskType,
        description,
        isCompleted,
        dueDate,
        plantThumbnail,
      );
}
