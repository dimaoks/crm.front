import 'package:go_router/go_router.dart';
import 'package:platform_admin/feature/field_creator/ui/field_creator_scope.dart';
import 'package:platform_admin/feature/field_creator/ui/field_creator_screen.dart';

final class AppRouter {
  const AppRouter._();

  static final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => FieldCreatorScope(child: FieldCreatorScreen()),
      ),
    ],
  );
}
