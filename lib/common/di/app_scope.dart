import 'package:flutter/material.dart';
import 'package:platform_admin/common/di/app_module.dart';

class AppScope extends StatefulWidget {
  const AppScope({super.key, required this.child});

  final Widget child;

  @override
  State<AppScope> createState() => _AppScopeState();
}

class _AppScopeState extends State<AppScope> {
  final _appDiModule = const AppModule();

  @override
  void dispose() {
    _appDiModule.unregisterScope();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder(
    future: _appDiModule.registerScope(),
    builder: (context, asyncSnapshot) {
      if (asyncSnapshot.connectionState != ConnectionState.done) {
        return const Center(child: CircularProgressIndicator());
      }

      return widget.child;
    },
  );
}
