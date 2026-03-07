import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sprint_model.freezed.dart';
part 'sprint_model.g.dart';

// Top-level timestamp converters for sprints
DateTime sprintTimestampFromJson(dynamic timestamp) {
  if (timestamp is Timestamp) return timestamp.toDate();
  if (timestamp is String) return DateTime.parse(timestamp);
  return DateTime.now();
}

dynamic sprintTimestampToJson(DateTime dateTime) =>
    Timestamp.fromDate(dateTime);

DateTime? sprintTimestampFromJsonNullable(dynamic timestamp) {
  if (timestamp == null) return null;
  if (timestamp is Timestamp) return timestamp.toDate();
  if (timestamp is String) return DateTime.parse(timestamp);
  return null;
}

dynamic sprintTimestampToJsonNullable(DateTime? dateTime) =>
    dateTime != null ? Timestamp.fromDate(dateTime) : null;

/// Sprint data model (FR18-FR21)
@freezed
class SprintModel with _$SprintModel {
  const SprintModel._();

  const factory SprintModel({
    required String id,
    required String projectId,
    required String title,
    @Default(<String>[]) List<String> taskIds,
    @Default(SprintStatus.planning) SprintStatus status,
    @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
    required DateTime startDate,
    @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
    required DateTime endDate,
    @JsonKey(fromJson: sprintTimestampFromJson, toJson: sprintTimestampToJson)
    required DateTime createdAt,
    @JsonKey(
        fromJson: sprintTimestampFromJsonNullable,
        toJson: sprintTimestampToJsonNullable)
    DateTime? completedAt,
    required String createdBy,
  }) = _SprintModel;

  factory SprintModel.fromJson(Map<String, dynamic> json) =>
      _$SprintModelFromJson(json);

  factory SprintModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return SprintModel.fromJson({...data, 'id': doc.id});
  }

  /// Duration in days
  int get durationDays => endDate.difference(startDate).inDays;

  /// Remaining days
  int get remainingDays {
    final now = DateTime.now();
    if (now.isAfter(endDate)) return 0;
    return endDate.difference(now).inDays;
  }

  /// Is the sprint active?
  bool get isActive => status == SprintStatus.active;

  /// Has the sprint ended?
  bool get isCompleted => status == SprintStatus.completed;
}

/// Sprint status enum
enum SprintStatus {
  @JsonValue('planning')
  planning,
  @JsonValue('active')
  active,
  @JsonValue('completed')
  completed,
}
