import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/domain/model/field_permission.dart';
import 'package:platform_admin/domain/model/permission_set.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';

class PermissionSetItem extends StatelessWidget {
  const PermissionSetItem({super.key, required this.permissionSet, required this.fieldPermission});

  final PermissionSet permissionSet;
  final FieldPermission? fieldPermission;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        Expanded(child: Text(permissionSet.label)),
        SizedBox(
          width: 100,
          child: Center(
            child: Checkbox(
              value: fieldPermission?.read ?? false,
              onChanged: (_) =>
                  context.read<FieldCreatorBloc>().add(FieldCreatorEvent.toggleReadPermission(permissionSet.id)),
            ),
          ),
        ),
        SizedBox(
          width: 100,
          child: Center(
            child: Checkbox(
              value: fieldPermission?.write ?? false,
              onChanged: (_) =>
                  context.read<FieldCreatorBloc>().add(FieldCreatorEvent.toggleWritePermission(permissionSet.id)),
            ),
          ),
        ),
      ],
    );
  }
}
