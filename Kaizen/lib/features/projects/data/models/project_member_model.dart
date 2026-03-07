import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_member_model.freezed.dart';
part 'project_member_model.g.dart';

DateTime memberTimestampFromJson(dynamic timestamp) {
  if (timestamp is Timestamp) return timestamp.toDate();
  if (timestamp is String) return DateTime.parse(timestamp);
  return DateTime.now();
}

dynamic memberTimestampToJson(DateTime dateTime) =>
    Timestamp.fromDate(dateTime);

/// Project team member info (FR15)
///
/// Fields: userId, name, surname, photoUrl, role, joinedAt
@freezed
class ProjectMemberModel with _$ProjectMemberModel {
  const factory ProjectMemberModel({
    required String userId,
    required String name,
    required String surname,
    String? photoUrl,
    String? role,
    @JsonKey(fromJson: memberTimestampFromJson, toJson: memberTimestampToJson)
    required DateTime joinedAt,
  }) = _ProjectMemberModel;

  factory ProjectMemberModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectMemberModelFromJson(json);
}
