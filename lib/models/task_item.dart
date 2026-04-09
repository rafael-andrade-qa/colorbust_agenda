class TaskItem {
  final String id;
  final String title;
  final bool completed;

  TaskItem({
    required this.id,
    required this.title,
    required this.completed,
  });

  factory TaskItem.fromMap(Map<String, dynamic> map) {
    return TaskItem(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      completed: map['completed'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'completed': completed,
    };
  }

  TaskItem copyWith({
    String? id,
    String? title,
    bool? completed,
  }) {
    return TaskItem(
      id: id ?? this.id,
      title: title ?? this.title,
      completed: completed ?? this.completed,
    );
  }
}
