import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../todo_controller.dart';

class TodoFilterBar extends ConsumerWidget {
  const TodoFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SegmentedButton<TodoFilter>(
        segments: const [
          ButtonSegment(value: TodoFilter.all, label: Text('All')),
          ButtonSegment(value: TodoFilter.active, label: Text('Active')),
          ButtonSegment(value: TodoFilter.done, label: Text('Done')),
        ],
        selected: {ref.watch(todoFilterProvider)},
        onSelectionChanged: (selection) =>
            ref.read(todoFilterProvider.notifier).select(selection.first),
      ),
    );
  }
}
