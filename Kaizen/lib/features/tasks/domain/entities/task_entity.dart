/// Pure task entity for domain layer
class TaskEntity {
  final String id;
  final String projectId;
  final String title;
  final String description;
  final String priority;
  final int? storyPoints;
  final String? assignedToUserId;
  final String status;
  final bool inSprint;
  final String? sprintId;
  final String createdBy;
  final DateTime createdAt;

  const TaskEntity({
    required this.id,
    required this.projectId,
    required this.title,
    required this.description,
    required this.priority,
    this.storyPoints,
    this.assignedToUserId,
    required this.status,
    required this.inSprint,
    this.sprintId,
    required this.createdBy,
    required this.createdAt,
  });
}
