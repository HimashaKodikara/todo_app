import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/widgets/message_view.dart';
import '../domain/todo.dart';
import 'todo_controller.dart';
import 'widgets/todo_filter_bar.dart';
import 'widgets/todo_tile.dart';

class TodoListScreen extends ConsumerWidget {
  const TodoListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(visibleTodosProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My To-Dos')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/new'),
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      body: Column(
        children: [
          const TodoFilterBar(),
          Expanded(
            child: todos.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => const MessageView(
                icon: Icons.error_outline,
                message: 'Could not load your to-dos.',
              ),
              data: (items) => items.isEmpty
                  ? const MessageView(
                      icon: Icons.checklist,
                      message: 'Nothing here yet.',
                    )
                  : _TodoList(items: items),
            ),
          ),
        ],
      ),
    );
  }
}

class _TodoList extends ConsumerWidget {
  const _TodoList({required this.items});

  final List<Todo> items;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(todoControllerProvider.notifier);

    return ListView.builder(
      // Space at the bottom, so the button never covers the last item.
      padding: const EdgeInsets.only(bottom: 96),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final todo = items[index];
        return TodoTile(
          key: ValueKey(todo.id),
          todo: todo,
          onToggle: () => controller.toggle(todo),
          onTap: () => context.push('/edit/${todo.id}'),
          onDelete: () {
            controller.delete(todo.id);
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text('Deleted "${todo.title}"'),
                  showCloseIcon: true,
                  action: SnackBarAction(
                    label: 'Undo',
                    onPressed: () => controller.save(todo),
                  ),
                ),
              );
          },
        );
      },
    );
  }
}
