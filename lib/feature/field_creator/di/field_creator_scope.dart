import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/data/repository/metadata_repository_impl.dart';
import 'package:platform_admin/data/repository/permission_repository_impl.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/di/field_creator_module.dart';

class FieldCreatorScope extends StatefulWidget {
  const FieldCreatorScope({super.key, required this.child});

  final Widget child;

  @override
  State<FieldCreatorScope> createState() => _FieldCreatorScopeState();
}

class _FieldCreatorScopeState extends State<FieldCreatorScope> {
  final _fieldCreatorDiModule = const FieldCreatorModule();

  @override
  void initState() {
    _fieldCreatorDiModule.registerScope();
    super.initState();
  }

  @override
  void dispose() {
    _fieldCreatorDiModule.unregisterScope();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => FieldCreatorBloc(
      permissionRepository: _fieldCreatorDiModule.get<PermissionRepositoryImpl>(),
      metadataRepository: _fieldCreatorDiModule.get<MetadataRepositoryImpl>(),
    )..add(const FieldCreatorEvent.fetch()),
    child: widget.child,
  );
}
