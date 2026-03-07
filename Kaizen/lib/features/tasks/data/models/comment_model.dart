import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'comment_model.freezed.dart';
part 'comment_model.g.dart';

DateTime commentTimestampFromJson(dynamic timestamp) {
  if (timestamp is Timestamp) return timestamp.toDate();
  if (timestamp is String) return DateTime.parse(timestamp);
  return DateTime.now();
}

dynamic commentTimestampToJson(DateTime dateTime) =>
    Timestamp.fromDate(dateTime);

/// Comment data model (FR25)
/// Subcollection: tasks/{taskId}/comments
@freezed
class CommentModel with _$CommentModel {
  const factory CommentModel({
    required String id,
    required String taskId,
    required String userId,
    required String userName,
    String? userPhotoUrl,
    required String text,
    @JsonKey(fromJson: commentTimestampFromJson, toJson: commentTimestampToJson)
    required DateTime createdAt,
  }) = _CommentModel;

  factory CommentModel.fromJson(Map<String, dynamic> json) =>
      _$CommentModelFromJson(json);

  factory CommentModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CommentModel.fromJson({...data, 'id': doc.id});
  }
}
