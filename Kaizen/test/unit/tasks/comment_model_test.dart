import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/features/tasks/data/models/comment_model.dart';

void main() {
  group('CommentModel', () {
    test('creates with required fields', () {
      final comment = CommentModel(
        id: 'comment-1',
        taskId: 'task-1',
        userId: 'user-1',
        userName: 'John Doe',
        text: 'This looks good!',
        createdAt: DateTime(2026, 1, 1),
      );

      expect(comment.id, 'comment-1');
      expect(comment.taskId, 'task-1');
      expect(comment.userId, 'user-1');
      expect(comment.userName, 'John Doe');
      expect(comment.text, 'This looks good!');
      expect(comment.userPhotoUrl, isNull);
    });

    test('creates with optional photo URL', () {
      final comment = CommentModel(
        id: 'comment-1',
        taskId: 'task-1',
        userId: 'user-1',
        userName: 'John Doe',
        userPhotoUrl: 'https://example.com/photo.jpg',
        text: 'Comment text',
        createdAt: DateTime(2026, 1, 1),
      );

      expect(comment.userPhotoUrl, 'https://example.com/photo.jpg');
    });

    test('serializes to JSON correctly', () {
      final comment = CommentModel(
        id: 'comment-1',
        taskId: 'task-1',
        userId: 'user-1',
        userName: 'John Doe',
        text: 'Great work!',
        createdAt: DateTime(2026, 1, 1),
      );

      final json = comment.toJson();
      expect(json['taskId'], 'task-1');
      expect(json['userId'], 'user-1');
      expect(json['userName'], 'John Doe');
      expect(json['text'], 'Great work!');
    });

    test('deserializes from JSON correctly', () {
      final json = {
        'id': 'comment-1',
        'taskId': 'task-1',
        'userId': 'user-1',
        'userName': 'Jane Smith',
        'text': 'Needs review',
        'createdAt': '2026-01-01T00:00:00.000',
      };

      final comment = CommentModel.fromJson(json);
      expect(comment.id, 'comment-1');
      expect(comment.userName, 'Jane Smith');
      expect(comment.text, 'Needs review');
    });

    test('copyWith works correctly', () {
      final comment = CommentModel(
        id: 'comment-1',
        taskId: 'task-1',
        userId: 'user-1',
        userName: 'John Doe',
        text: 'Original',
        createdAt: DateTime(2026, 1, 1),
      );

      final updated = comment.copyWith(text: 'Updated text');
      expect(updated.text, 'Updated text');
      expect(updated.id, 'comment-1');
      expect(updated.userName, 'John Doe');
    });
  });
}
