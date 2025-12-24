import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/domain/repository/territories/territories_repository.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_bloc.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_event.dart';
import 'package:platform_admin/feature/territories_manager/di/territories_manager_module.dart';

class TerritoriesManagerScope extends StatefulWidget {
  const TerritoriesManagerScope({super.key, required this.child});

  final Widget child;

  @override
  State<TerritoriesManagerScope> createState() => _TerritoriesManagerScopeState();
}

class _TerritoriesManagerScopeState extends State<TerritoriesManagerScope> {
  final _territoriesManagerDiModule = const TerritoriesManagerModule();

  @override
  void initState() {
    _territoriesManagerDiModule.registerScope();
    super.initState();
  }

  @override
  void dispose() {
    _territoriesManagerDiModule.unregisterScope();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) =>
        TerritoriesManagerBloc(territoriesRepository: _territoriesManagerDiModule.get<TerritoriesRepository>())
          ..add(const TerritoriesManagerEvent.loadTerritoryModels()),
    child: widget.child,
  );
}
