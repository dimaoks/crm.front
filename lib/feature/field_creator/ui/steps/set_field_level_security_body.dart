import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/ui/platform_search_text_field.dart';
import 'package:platform_admin/domain/model/permission_set.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_state.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_step.dart';
import 'package:platform_admin/feature/field_creator/ui/permission_set_item.dart';
import 'package:platform_admin/feature/field_creator/ui/permission_sets_header.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/step_title.dart';

class SetFieldLevelSecurityBody extends StatelessWidget {
  const SetFieldLevelSecurityBody({super.key});

  bool buildWhen(FieldCreatorState previous, FieldCreatorState current) =>
      previous.fieldTypes != current.fieldTypes ||
      previous.step != current.step ||
      previous.permissions != current.permissions ||
      const DeepCollectionEquality().equals(
        current.step.fieldConfiguration?.permissions,
        previous.step.fieldConfiguration?.permissions,
      ) ||
      previous.sortOrder != current.sortOrder;

  @override
  Widget build(BuildContext context) => BlocBuilder<FieldCreatorBloc, FieldCreatorState>(
    buildWhen: buildWhen,
    builder: (context, state) {
      final step = state.step;
      final configuration = step.fieldConfiguration;

      return Column(
        children: [
          const SizedBox(height: 8),
          StepTitle(
            title: L10n.of('ADMIN_TOOL.PLATFORM.FIELD_LEVEL_SECURITY'),
            stepNumber: '3',
            disabled: step is! SetFieldLevelSecurity,
            filled: false,
            showAction: step is SetFieldLevelSecurity,
            action: PlatformSearchTextField(
              onChanged: (value) => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.searchPermissionSets(value)),
            ),
          ),
          const SizedBox(height: 16),
          AnimatedCrossFade(
            firstChild: Column(
              children: [
                PermissionSetsHeader(
                  sortOrder: state.sortOrder,
                  allReadSelected: state.filteredPermissions.every(
                    (permission) => state.step.fieldConfiguration?.permissions[permission.id]?.read == true,
                  ),
                  allWriteSelected: state.filteredPermissions.every(
                    (permission) => state.step.fieldConfiguration?.permissions[permission.id]?.write == true,
                  ),
                ),
                const SizedBox(height: 4),
                BlocSelector<FieldCreatorBloc, FieldCreatorState, List<PermissionSet>>(
                  selector: (state) => state.filteredPermissions,
                  builder: (context, permissions) => Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 4,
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
              ],
            ),
            secondChild: const SizedBox.shrink(),
            crossFadeState: step is SetFieldLevelSecurity ? CrossFadeState.showFirst : CrossFadeState.showSecond,
            duration: Durations.medium3,
          ),
        ],
      );
    },
  );
}
