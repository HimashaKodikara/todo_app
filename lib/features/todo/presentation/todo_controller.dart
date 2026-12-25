import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/todo.dart';
import '../domain/todo_repository.dart';
import '../todo_providers.dart';

enum TodoFilter { all, active, done }

final todoControllerProvider =
    AsyncNotifierProvider<TodoController, List<Todo>>(TodoController.new);

final todoFilterProvider =
    NotifierProvider<TodoFilterController, TodoFilter>(
  TodoFilterController.new,
);

/// Todos after the filter: open ones first, then newest first.
final visibleTodosProvider = Provider<AsyncValue<List<Todo>>>((ref) {
  final filter = ref.watch(todoFilterProvider);
  return ref.watch(todoControllerProvider).whenData((todos) {
    final visible = todos.where((todo) {
      return switch (filter) {
        TodoFilter.all => true,
        TodoFilter.active => !todo.isDone,
        TodoFilter.done => todo.isDone,
      };
    }).toList();
    visible.sort((a, b) {
      if (a.isDone != b.isDone) return a.isDone ? 1 : -1;
      return b.createdAt.compareTo(a.createdAt);
    });
    return visible;
  });
});

class TodoFilterController extends Notifier<TodoFilter> {
  @override
  TodoFilter build() => TodoFilter.all;

  void select(TodoFilter filter) => state = filter;
}

/// Each change updates the screen first, then saves to storage.
class TodoController extends AsyncNotifier<List<Todo>> {
  TodoRepository get _repository => ref.read(todoRepositoryProvider);

  List<Todo> get _todos => state.valueOrNull ?? const [];

  @override
  Future<List<Todo>> build() => ref.watch(todoRepositoryProvider).getAll();

  Todo? findById(String id) {
    for (final todo in _todos) {
      if (todo.id == id) return todo;
    }
    return null;
  }

  Future<void> add({required String title, String note = ''}) {
    final now = DateTime.now();
    return save(
      Todo(
        id: now.microsecondsSinceEpoch.toString(),
        title: title,
        note: note,
        createdAt: now,
      ),
    );
  }

  Future<void> toggle(Todo todo) => save(todo.copyWith(isDone: !todo.isDone));

  /// Adds the todo, or replaces the one with the same id.
  Future<void> save(Todo todo) async {
    state = AsyncData([
      for (final item in _todos)
        if (item.id != todo.id) item,
      todo,
    ]);
    await _repository.save(todo);
  }

  Future<void> delete(String id) async {
    state = AsyncData([
      for (final item in _todos)
        if (item.id != id) item,
    ]);
    await _repository.delete(id);
  }
}
