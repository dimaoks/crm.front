import 'package:go_router/go_router.dart';
import 'package:platform_admin/feature/field_creator/ui/field_creator_scope.dart';
import 'package:platform_admin/feature/field_creator/ui/field_creator_screen.dart';
import 'package:platform_admin/feature/field_creator/ui/preview_screen.dart';

final class AppRouter {
  const AppRouter._();

  static final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const FieldCreatorScope(child: FieldCreatorScreen()),
        routes: [
          GoRoute(
            path: 'preview',
            builder: (context, state) => PreviewScreen(configuration: state.extra as Map<String, dynamic>),
          ),
        ],
      ),
    ],
  );
}
