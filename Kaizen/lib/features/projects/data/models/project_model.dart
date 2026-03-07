import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'project_member_model.dart';

part 'project_model.freezed.dart';
part 'project_model.g.dart';

// Top-level Firestore Timestamp converters
DateTime projectTimestampFromJson(dynamic timestamp) {
  if (timestamp is Timestamp) return timestamp.toDate();
  if (timestamp is String) return DateTime.parse(timestamp);
  return DateTime.now();
}

dynamic projectTimestampToJson(DateTime dateTime) =>
    Timestamp.fromDate(dateTime);

DateTime? projectTimestampFromJsonNullable(dynamic timestamp) {
  if (timestamp == null) return null;
  if (timestamp is Timestamp) return timestamp.toDate();
  if (timestamp is String) return DateTime.parse(timestamp);
  return null;
}

dynamic projectTimestampToJsonNullable(DateTime? dateTime) =>
    dateTime != null ? Timestamp.fromDate(dateTime) : null;

/// Project data model (FR07-FR17)
///
/// Fields: id, title, description, photoUrl, mode, creatorId,
///         members, currentSprintId, taskIds, createdAt, updatedAt
@freezed
class ProjectModel with _$ProjectModel {
  const factory ProjectModel({
    required String id,
    required String title,
    @Default('') String description,
    String? photoUrl,
    required ProjectMode mode,
    required String creatorId,
    @Default([]) List<ProjectMemberModel> members,
    String? currentSprintId,
    @Default([]) List<String> taskIds,
    @JsonKey(fromJson: projectTimestampFromJson, toJson: projectTimestampToJson)
    required DateTime createdAt,
    @JsonKey(
        fromJson: projectTimestampFromJsonNullable,
        toJson: projectTimestampToJsonNullable)
    DateTime? updatedAt,
  }) = _ProjectModel;

  factory ProjectModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectModelFromJson(json);

  factory ProjectModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ProjectModel.fromJson({...data, 'id': doc.id});
  }
}

/// Project mode (FR14)
enum ProjectMode {
  @JsonValue('personal')
  personal,
  @JsonValue('work')
  work,
}
