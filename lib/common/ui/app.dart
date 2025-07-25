import 'package:flutter/material.dart';
import 'package:platform_admin/common/router/app_router.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: Colors.white,
        applyElevationOverlayColor: false,
        appBarTheme: AppBarTheme().copyWith(color: Colors.white),
      ),
    );
  }
}
