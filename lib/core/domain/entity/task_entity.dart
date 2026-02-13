class TaskEntity {
  const TaskEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.completedAt,
    required this.createdAt,
    required this.isCompleted,
  });

  final int id;
  final String title;
  final String? description;
  final bool isCompleted;
  final DateTime? completedAt;
  final DateTime createdAt;
}
