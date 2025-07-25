import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/domain/model/permission_set.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_state.dart';
import 'package:platform_admin/feature/field_creator/ui/permission_set_item.dart';
import 'package:platform_admin/feature/field_creator/ui/permission_sets_header.dart';

class SetFieldLevelSecurityBody extends StatelessWidget {
  const SetFieldLevelSecurityBody({super.key, required this.configuration});

  final FieldConfiguration configuration;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.cancel())),
        title: const Text('Set Field Level Security'),
        centerTitle: false,
        actions: [
          TextButton(
            onPressed: () => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.save()),
            child: const Text('Save'),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Field: ${configuration.label}'),
                Text('API Name: ${configuration.apiName}'),
                Text('Description: ${configuration.description}'),
              ],
            ),
          ),

          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300, width: 1)),
            margin: EdgeInsets.all(8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                PermissionSetsHeader(),
                BlocSelector<FieldCreatorBloc, FieldCreatorState, List<PermissionSet>>(
                  selector: (state) => state.permissions,
                  builder: (context, permissions) => Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: permissions
                          .map(
                            (permission) => PermissionSetItem(
                              permissionSet: permission,
                              fieldPermission: configuration.permissions[permission.id],
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
