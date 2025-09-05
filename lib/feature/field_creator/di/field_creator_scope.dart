import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/domain/model/field_metadata.dart';
import 'package:platform_admin/domain/repository/metadata_repository.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/di/field_creator_module.dart';

class FieldCreatorScope extends StatefulWidget {
  const FieldCreatorScope({super.key, required this.child, this.field});

  final Widget child;
  final FieldMetadata? field;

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
    create: (context) {
      final field = widget.field;
      final event = field != null ? FieldCreatorEvent.edit(field: field) : const FieldCreatorEvent.fetch();

      return FieldCreatorBloc(metadataRepository: _fieldCreatorDiModule.get<MetadataRepository>())..add(event);
    },
    child: widget.child,
  );
}
