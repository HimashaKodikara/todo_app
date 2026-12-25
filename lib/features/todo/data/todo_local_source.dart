import 'dart:convert';

import '../../../core/storage/local_storage.dart';
import '../domain/todo.dart';
import 'todo_dto.dart';

/// Stores all todos on the device as one JSON string.
class TodoLocalSource {
  const TodoLocalSource(this._storage);

  static const _key = 'todos';

  final LocalStorage _storage;

  List<Todo> readAll() {
    final raw = _storage.readString(_key);
    if (raw == null) return [];
    return (jsonDecode(raw) as List<dynamic>)
        .map((item) => TodoDto.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> writeAll(List<Todo> todos) {
    return _storage.writeString(
      _key,
      jsonEncode(todos.map(TodoDto.toJson).toList()),
    );
  }
}
