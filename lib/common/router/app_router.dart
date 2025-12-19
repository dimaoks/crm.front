import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:platform_admin/common/di/app_scope.dart';
import 'package:platform_admin/feature/object/di/object_scope.dart';
import 'package:platform_admin/feature/object/ui/object_screen.dart';
import 'package:platform_admin/feature/object_list/bloc/object_list_bloc.dart';
import 'package:platform_admin/feature/object_list/bloc/object_list_event.dart';
import 'package:platform_admin/feature/object_list/di/object_list_scope.dart';
import 'package:platform_admin/feature/object_list/ui/object_list_screen.dart';
import 'package:platform_admin/feature/territories_manager/di/territories_manager_scope.dart';
import 'package:platform_admin/feature/territories_manager/ui/territories_manager_screen.dart';

final class AppRouter {
  const AppRouter._();

  // TODO: Temporary flag to switch between Object List and Territories Manager as the home screen, will be removed later
  static const showTerritoriesManager = true;

  static final router = GoRouter(
    routes: [
      if (!showTerritoriesManager)
        ShellRoute(
          builder: (context, _, child) => AppScope(child: ObjectListScope(child: child)),
          routes: [
            GoRoute(
              path: '/',
              builder: (_, _) => const ObjectListScreen(),
              routes: [
                GoRoute(
                  path: 'object/:objectApiName',
                  builder: (ctx, state) => ObjectScope(
                    objectApiName: state.pathParameters['objectApiName'],
                    child: const ObjectScreen(),
                    valueChanged: () => ctx.read<ObjectListBloc>().add(const ObjectListEvent.fetch()),
                  ),
                ),
              ],
            ),
          ],
        ),
      if (showTerritoriesManager)
        ShellRoute(
          builder: (context, _, child) => AppScope(child: TerritoriesManagerScope(child: child)),
          routes: [GoRoute(path: '/', builder: (_, _) => const TerritoriesManagerScreen())],
        ),
    ],
  );
}
