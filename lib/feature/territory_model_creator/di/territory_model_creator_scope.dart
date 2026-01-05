import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/domain/repository/territories/territories_repository.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification_bloc.dart';
import 'package:platform_admin/feature/territory_model_creator/bloc/territory_model_creator_bloc.dart';
import 'package:platform_admin/feature/territory_model_creator/di/territory_model_creator_module.dart';

class TerritoryModelCreatorScope extends StatefulWidget {
  const TerritoryModelCreatorScope({super.key, required this.child, this.territory});

  final Widget child;
  final TerritoryModel? territory;

  @override
  State<TerritoryModelCreatorScope> createState() => _TerritoryModelCreatorScopeState();
}

class _TerritoryModelCreatorScopeState extends State<TerritoryModelCreatorScope> {
  final _territoryModelCreatorDiModule = const TerritoryModelCreatorModule();

  @override
  void initState() {
    _territoryModelCreatorDiModule.registerScope();
    super.initState();
  }

  @override
  void dispose() {
    _territoryModelCreatorDiModule.unregisterScope();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => TerritoryModelCreatorBloc(
      territoriesRepository: _territoryModelCreatorDiModule.get<TerritoriesRepository>(),
      notificationBloc: context.read<AppNotificationBloc>(),
      territory: widget.territory,
    ),
    child: widget.child,
  );
}
