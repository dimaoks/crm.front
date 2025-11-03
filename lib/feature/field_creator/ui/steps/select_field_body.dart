import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_state.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_step.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/select_field_type_group.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/step_edit_button.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/step_title.dart';

class SelectFieldBody extends StatelessWidget {
  const SelectFieldBody({super.key});

  bool buildWhen(FieldCreatorState previous, FieldCreatorState current) =>
      previous.fieldTypes != current.fieldTypes || previous.step != current.step;

  @override
  Widget build(BuildContext context) => BlocBuilder<FieldCreatorBloc, FieldCreatorState>(
    buildWhen: buildWhen,
    builder: (context, state) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StepTitle(
          title: L10n.of('ADMIN_TOOL.PLATFORM.FIELD_TYPE'),
          stepNumber: '1',
          disabled: false,
          filled: state.step is! SelectField,
          showAction: state.step is! SelectField,
          action: Row(
            children: [
              StepEditButton(
                onEdit: () => context.read<FieldCreatorBloc>().add(const FieldCreatorEvent.editSelectedField()),
              ),
              Expanded(
                child: Text(
                  state.step.fieldConfiguration?.name ?? '',
                  style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        AnimatedCrossFade(
          firstChild: Visibility(visible: state.step is SelectField, child: const SelectFieldTypeGroup()),
          secondChild: const SizedBox.shrink(),
          crossFadeState: state.step is SelectField ? CrossFadeState.showFirst : CrossFadeState.showSecond,
          duration: Durations.medium1,
        ),
      ],
    ),
  );
}
