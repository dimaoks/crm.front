import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/domain/repository/metadata_repository.dart';
import 'package:platform_admin/feature/object_list/bloc/object_list_bloc.dart';
import 'package:platform_admin/feature/object_list/bloc/object_list_event.dart';
import 'package:platform_admin/feature/object_list/di/object_list_module.dart';

class ObjectListScope extends StatefulWidget {
  const ObjectListScope({super.key, required this.child});

  final Widget child;

  @override
  State<ObjectListScope> createState() => _ObjectListScopeState();
}

class _ObjectListScopeState extends State<ObjectListScope> {
  final _objectListDiModule = const ObjectListModule();

  @override
  void initState() {
    _objectListDiModule.registerScope();
    super.initState();
  }

  @override
  void dispose() {
    _objectListDiModule.unregisterScope();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) =>
        ObjectListBloc(metadataRepository: _objectListDiModule.get<MetadataRepository>())
          ..add(const ObjectListEvent.fetch()),
    child: widget.child,
  );
}
