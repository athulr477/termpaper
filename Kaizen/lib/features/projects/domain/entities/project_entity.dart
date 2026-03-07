/// Pure project entity for domain layer
class ProjectEntity {
  final String id;
  final String title;
  final String description;
  final String? photoUrl;
  final String mode;
  final String creatorId;
  final int membersCount;
  final String? currentSprintId;
  final int tasksCount;
  final DateTime createdAt;

  const ProjectEntity({
    required this.id,
    required this.title,
    required this.description,
    this.photoUrl,
    required this.mode,
    required this.creatorId,
    required this.membersCount,
    this.currentSprintId,
    required this.tasksCount,
    required this.createdAt,
  });

  bool get isPersonal => mode == 'personal';
  bool get isWork => mode == 'work';
  bool get hasActiveSprint => currentSprintId != null;
}
