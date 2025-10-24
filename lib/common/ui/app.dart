import 'package:flutter/material.dart';
import 'package:platform_admin/common/router/app_router.dart';
import 'package:platform_admin/feature/notification/di/app_notification_scope.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    routerConfig: AppRouter.router,
    debugShowCheckedModeBanner: false,
    theme: ThemeData.light().copyWith(
      scaffoldBackgroundColor: Colors.white,
      applyElevationOverlayColor: false,
      appBarTheme: const AppBarTheme().copyWith(backgroundColor: Colors.white),
    ),
    builder: (context, child) => AppNotificationScope(child: child ?? const SizedBox.shrink()),
  );
}
