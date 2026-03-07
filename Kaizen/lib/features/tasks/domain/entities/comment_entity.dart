/// Pure comment entity for domain layer
class CommentEntity {
  final String id;
  final String taskId;
  final String userId;
  final String userName;
  final String? userPhotoUrl;
  final String text;
  final DateTime createdAt;

  const CommentEntity({
    required this.id,
    required this.taskId,
    required this.userId,
    required this.userName,
    this.userPhotoUrl,
    required this.text,
    required this.createdAt,
  });
}
