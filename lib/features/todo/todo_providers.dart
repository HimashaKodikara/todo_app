import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/local_storage.dart';
import 'data/todo_local_source.dart';
import 'data/todo_repository_impl.dart';
import 'domain/todo_repository.dart';

/// Wires the data layer to the domain contract.
final todoRepositoryProvider = Provider<TodoRepository>(
  (ref) => TodoRepositoryImpl(
    TodoLocalSource(ref.watch(localStorageProvider)),
  ),
);
