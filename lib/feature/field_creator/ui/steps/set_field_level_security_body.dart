import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/domain/model/permission_set.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_state.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_step.dart';
import 'package:platform_admin/feature/field_creator/ui/permission_set_item.dart';
import 'package:platform_admin/feature/field_creator/ui/permission_sets_header.dart';

class SetFieldLevelSecurityBody extends StatelessWidget {
  const SetFieldLevelSecurityBody({super.key});

  bool buildWhen(FieldCreatorState previous, FieldCreatorState current) {
    return previous.fieldTypes != current.fieldTypes ||
        previous.step != current.step ||
        previous.permissions != current.permissions ||
        DeepCollectionEquality().equals(
          current.step.fieldConfiguration?.permissions,
          previous.step.fieldConfiguration?.permissions,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FieldCreatorBloc, FieldCreatorState>(
      buildWhen: buildWhen,
      builder: (context, state) {
        final step = state.step;
        final configuration = step.fieldConfiguration;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: AnimatedSwitcher(
            duration: Durations.medium4,
            child: step is SetFieldLevelSecurity ? _EditView(configuration: configuration) : _InactiveView(),
          ),
        );
      },
    );
  }
}

class _EditView extends StatelessWidget {
  const _EditView({required this.configuration});

  final FieldConfiguration? configuration;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Establish field-level security',
                    style: textTheme.titleLarge?.copyWith(color: Colors.black),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    context.go('./preview', extra: configuration?.toJson());
                    Future.delayed(Durations.long1, () {
                      if (context.mounted) context.read<FieldCreatorBloc>().add(FieldCreatorEvent.editSelectedField());
                    });
                  },
                  child: const Text('Save'),
                ),
              ],
            ),
            SizedBox(height: 16),
            PermissionSetsHeader(),
            BlocSelector<FieldCreatorBloc, FieldCreatorState, List<PermissionSet>>(
              selector: (state) => state.permissions,
              builder: (context, permissions) => Container(
                decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300, width: 1)),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: permissions
                        .map(
                          (permission) => PermissionSetItem(
                            permissionSet: permission,
                            fieldPermission: configuration?.permissions[permission.id],
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InactiveView extends StatelessWidget {
  const _InactiveView();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      color: Colors.grey.shade200,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Establish field-level security', style: textTheme.titleLarge?.copyWith(color: Colors.grey.shade500)),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Select the profiles to which you want to grant edit access to this field via field-level security. The field will be hidden from all profiles if you do not add it to field-level security.',
                  style: textTheme.bodyMedium?.copyWith(color: Colors.grey.shade500),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
