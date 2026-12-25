import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../domain/todo.dart';
import 'todo_controller.dart';

/// Adds a todo, or edits one when [todoId] is given.
class TodoFormScreen extends ConsumerStatefulWidget {
  const TodoFormScreen({super.key, this.todoId});

  final String? todoId;

  @override
  ConsumerState<TodoFormScreen> createState() => _TodoFormScreenState();
}

class _TodoFormScreenState extends ConsumerState<TodoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _note;
  Todo? _existing;

  @override
  void initState() {
    super.initState();
    final id = widget.todoId;
    if (id != null) {
      _existing = ref.read(todoControllerProvider.notifier).findById(id);
    }
    _title = TextEditingController(text: _existing?.title);
    _note = TextEditingController(text: _existing?.note);
  }

  @override
  void dispose() {
    _title.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final controller = ref.read(todoControllerProvider.notifier);
    final title = _title.text.trim();
    final note = _note.text.trim();
    final existing = _existing;

    if (existing == null) {
      await controller.add(title: title, note: note);
    } else {
      await controller.save(existing.copyWith(title: title, note: note));
    }
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_existing == null ? 'New to-do' : 'Edit to-do'),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextFormField(
                key: const Key('title-field'),
                controller: _title,
                autofocus: _existing == null,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) => (value ?? '').trim().isEmpty
                    ? 'Please enter a title'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const Key('note-field'),
                controller: _note,
                minLines: 3,
                maxLines: 6,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Note (optional)',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(onPressed: _submit, child: const Text('Save')),
            ],
          ),
        ),
      ),
    );
  }
}
