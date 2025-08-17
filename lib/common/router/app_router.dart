import 'package:go_router/go_router.dart';
import 'package:platform_admin/feature/object/ui/object_screen.dart';
import 'package:platform_admin/feature/object_list/di/object_list_scope.dart';
import 'package:platform_admin/feature/object_list/ui/object_list_screen.dart';

final class AppRouter {
  const AppRouter._();

  static final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const ObjectListScope(child: ObjectListScreen()),
        routes: [GoRoute(path: ':id', builder: (_, __) => const ObjectScreen())],
      ),
    ],
  );
}
