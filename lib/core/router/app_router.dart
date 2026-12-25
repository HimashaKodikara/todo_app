import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/todo/presentation/todo_form_screen.dart';
import '../../features/todo/presentation/todo_list_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const TodoListScreen(),
        routes: [
          GoRoute(
            path: 'new',
            builder: (context, state) => const TodoFormScreen(),
          ),
          GoRoute(
            path: 'edit/:id',
            builder: (context, state) =>
                TodoFormScreen(todoId: state.pathParameters['id']),
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
