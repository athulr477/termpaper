import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

// Top-level Firestore Timestamp converters (must be top-level for Freezed)
DateTime timestampFromJson(dynamic timestamp) {
  if (timestamp is Timestamp) return timestamp.toDate();
  if (timestamp is String) return DateTime.parse(timestamp);
  return DateTime.now();
}

dynamic timestampToJson(DateTime dateTime) => Timestamp.fromDate(dateTime);

DateTime? timestampFromJsonNullable(dynamic timestamp) {
  if (timestamp == null) return null;
  if (timestamp is Timestamp) return timestamp.toDate();
  if (timestamp is String) return DateTime.parse(timestamp);
  return null;
}

dynamic timestampToJsonNullable(DateTime? dateTime) =>
    dateTime != null ? Timestamp.fromDate(dateTime) : null;

/// User data model for Firestore (FR01-FR06)
///
/// Fields: id, email, name, surname, photoUrl,
///         userType, scrumRole, projectIds,
///         createdAt, lastLoginAt
@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    required String name,
    required String surname,
    String? photoUrl,
    required UserType userType,
    ScrumRole? scrumRole,
    @Default([]) List<String> projectIds,
    @JsonKey(fromJson: timestampFromJson, toJson: timestampToJson)
    required DateTime createdAt,
    @JsonKey(
        fromJson: timestampFromJsonNullable,
        toJson: timestampToJsonNullable)
    DateTime? lastLoginAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  /// Create from Firestore document snapshot
  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel.fromJson({...data, 'id': doc.id});
  }
}

/// User types for registration (FR01)
enum UserType {
  @JsonValue('normal')
  normal,
  @JsonValue('scrum_team')
  scrumTeam,
}

/// Scrum team roles (FR01, FR15)
enum ScrumRole {
  @JsonValue('scrum_master')
  scrumMaster,
  @JsonValue('product_owner')
  productOwner,
  @JsonValue('developer')
  developer,
}
