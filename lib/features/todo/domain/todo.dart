/// Plain Dart entity: no Flutter, JSON or storage code here.
class Todo {
  const Todo({
    required this.id,
    required this.title,
    required this.createdAt,
    this.note = '',
    this.isDone = false,
  });

  final String id;
  final String title;
  final String note;
  final bool isDone;
  final DateTime createdAt;

  Todo copyWith({String? title, String? note, bool? isDone}) {
    return Todo(
      id: id,
      createdAt: createdAt,
      title: title ?? this.title,
      note: note ?? this.note,
      isDone: isDone ?? this.isDone,
    );
  }
}
