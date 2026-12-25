import '../domain/todo.dart';
import '../domain/todo_repository.dart';
import 'todo_local_source.dart';

class TodoRepositoryImpl implements TodoRepository {
  const TodoRepositoryImpl(this._source);

  final TodoLocalSource _source;

  @override
  Future<List<Todo>> getAll() async => _source.readAll();

  @override
  Future<void> save(Todo todo) async {
    final todos = _source.readAll();
    final index = todos.indexWhere((item) => item.id == todo.id);
    if (index == -1) {
      todos.add(todo);
    } else {
      todos[index] = todo;
    }
    await _source.writeAll(todos);
  }

  @override
  Future<void> delete(String id) async {
    final todos = _source.readAll()..removeWhere((item) => item.id == id);
    await _source.writeAll(todos);
  }
}
