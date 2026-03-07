/// Pure sprint entity for domain layer
class SprintEntity {
  final String id;
  final String projectId;
  final String title;
  final List<String> taskIds;
  final String status;
  final DateTime startDate;
  final DateTime endDate;
  final DateTime createdAt;
  final DateTime? completedAt;
  final String createdBy;

  const SprintEntity({
    required this.id,
    required this.projectId,
    required this.title,
    required this.taskIds,
    required this.status,
    required this.startDate,
    required this.endDate,
    required this.createdAt,
    this.completedAt,
    required this.createdBy,
  });
}
