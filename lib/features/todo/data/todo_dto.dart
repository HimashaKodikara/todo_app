import '../domain/todo.dart';

/// Maps a [Todo] to and from JSON.
abstract final class TodoDto {
  static Todo fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'] as String,
      title: json['title'] as String,
      note: json['note'] as String? ?? '',
      isDone: json['isDone'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  static Map<String, dynamic> toJson(Todo todo) {
    return {
      'id': todo.id,
      'title': todo.title,
      'note': todo.note,
      'isDone': todo.isDone,
      'createdAt': todo.createdAt.toIso8601String(),
    };
  }
}
