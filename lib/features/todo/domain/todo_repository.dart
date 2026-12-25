import 'todo.dart';

/// Contract used by the presentation layer. Swap the implementation
/// (local storage, REST API, ...) without touching the UI.
abstract interface class TodoRepository {
  Future<List<Todo>> getAll();

  /// Adds the todo, or replaces the one with the same id.
  Future<void> save(Todo todo);

  Future<void> delete(String id);
}
