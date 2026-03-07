import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_model.freezed.dart';
part 'task_model.g.dart';

// Top-level timestamp converters for tasks
DateTime taskTimestampFromJson(dynamic timestamp) {
  if (timestamp is Timestamp) return timestamp.toDate();
  if (timestamp is String) return DateTime.parse(timestamp);
  return DateTime.now();
}

dynamic taskTimestampToJson(DateTime dateTime) =>
    Timestamp.fromDate(dateTime);

DateTime? taskTimestampFromJsonNullable(dynamic timestamp) {
  if (timestamp == null) return null;
  if (timestamp is Timestamp) return timestamp.toDate();
  if (timestamp is String) return DateTime.parse(timestamp);
  return null;
}

dynamic taskTimestampToJsonNullable(DateTime? dateTime) =>
    dateTime != null ? Timestamp.fromDate(dateTime) : null;

/// Task data model (FR22-FR25)
@freezed
class TaskModel with _$TaskModel {
  const factory TaskModel({
    required String id,
    required String projectId,
    required String title,
    @Default('') String description,
    @Default(TaskPriority.medium) TaskPriority priority,
    int? storyPoints,
    String? assignedToUserId,
    @Default(TaskStatus.toDo) TaskStatus status,
    @Default(false) bool inSprint,
    String? sprintId,
    required String createdBy,
    @JsonKey(fromJson: taskTimestampFromJson, toJson: taskTimestampToJson)
    required DateTime createdAt,
    @JsonKey(
        fromJson: taskTimestampFromJsonNullable,
        toJson: taskTimestampToJsonNullable)
    DateTime? updatedAt,
  }) = _TaskModel;

  factory TaskModel.fromJson(Map<String, dynamic> json) =>
      _$TaskModelFromJson(json);

  factory TaskModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TaskModel.fromJson({...data, 'id': doc.id});
  }
}

/// Task priority levels
enum TaskPriority {
  @JsonValue('high')
  high,
  @JsonValue('medium')
  medium,
  @JsonValue('low')
  low,
}

/// Task status
enum TaskStatus {
  @JsonValue('to_do')
  toDo,
  @JsonValue('in_progress')
  inProgress,
  @JsonValue('done')
  done,
}
