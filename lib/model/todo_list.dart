/// Represents a task in the pet task list.
class TodoList {
  const TodoList({
    required this.id,
    this.title,
    this.description,
    this.actionTitle,
    this.actionUrl,
    this.isCompleted,
    this.isLoading = false,
  });

  /// Creates a todo item from a JSON-compatible map.
  factory TodoList.fromJson(Map<String, dynamic> json) {
    return TodoList(
      id: json['id'] as String,
      title: json['title']?.toString(),
      description: json['description']?.toString(),
      actionTitle: json['actionTitle']?.toString(),
      actionUrl: json['actionUrl']?.toString(),
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }

  final String id;
  final String? title;
  final String? description;
  final String? actionTitle;
  final String? actionUrl;
  final bool? isCompleted;
  final bool isLoading;

  /// Creates a copy with optionally changed completion state.
  TodoList copyWith({
    String? id,
    String? title,
    String? description,
    String? actionTitle,
    String? actionUrl,
    bool? isCompleted,
    bool? isLoading,
  }) {
    return TodoList(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      actionTitle: actionTitle ?? this.actionTitle,
      actionUrl: actionUrl ?? this.actionUrl,
      isCompleted: isCompleted ?? this.isCompleted,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  /// Converts this todo item to a JSON-compatible map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'actionTitle': actionTitle,
      'actionUrl': actionUrl,
      'isCompleted': isCompleted,
    };
  }
}
