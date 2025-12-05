import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/ui/platform_filled_button.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_state.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_step.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/association_reference_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/boolean_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/composition_reference_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/date_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/date_time_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/decimal_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/email_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/integer_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/multi_select_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/phone_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/plain_text_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/rich_text_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/single_select_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/text_area_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/time_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/url_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/step_edit_button.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/step_title.dart';

class ConfigureSelectedFieldBody extends StatelessWidget {
  const ConfigureSelectedFieldBody({super.key});

  bool buildWhen(FieldCreatorState previous, FieldCreatorState current) =>
      previous.step.fieldConfiguration != current.step.fieldConfiguration ||
      previous.step != current.step ||
      const DeepCollectionEquality().equals(
        previous.step.fieldConfiguration?.errors,
        current.step.fieldConfiguration?.errors,
      );

  @override
  Widget build(BuildContext context) => BlocBuilder<FieldCreatorBloc, FieldCreatorState>(
    // buildWhen: buildWhen,
    builder: (context, state) {
      final step = state.step;
      final configuration = step.fieldConfiguration;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 8),
          StepTitle(
            title: L10n.of('ADMIN_TOOL.PLATFORM.CONFIGURATION'),
            stepNumber: '2',
            disabled: step is! ConfigureSelectedField,
            filled: step is SetFieldLevelSecurity,
            showAction: step is SetFieldLevelSecurity,
            action: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                StepEditButton(
                  onEdit: () => context.read<FieldCreatorBloc>().add(const FieldCreatorEvent.editFieldConfiguration()),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AnimatedCrossFade(
            firstChild: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                spacing: 16,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  switch (configuration) {
                    PlainTextFieldConfiguration() => PlainTextConfigurationBody(configuration: configuration),
                    EmailFieldConfiguration() => EmailConfigurationBody(configuration: configuration),
                    PhoneFieldConfiguration() => PhoneConfigurationBody(configuration: configuration),
                    UrlFieldConfiguration() => UrlConfigurationBody(configuration: configuration),
                    TextAreaFieldConfiguration() => TextAreaConfigurationBody(configuration: configuration),
                    RichTextFieldConfiguration() => RichTextConfigurationBody(configuration: configuration),
                    IntegerFieldConfiguration() => IntegerConfigurationBody(configuration: configuration),
                    DecimalFieldConfiguration() => DecimalConfigurationBody(configuration: configuration),
                    BooleanFieldConfiguration() => BooleanConfigurationBody(configuration: configuration),
                    DateFieldConfiguration() => DateConfigurationBody(configuration: configuration),
                    DateTimeFieldConfiguration() => DateTimeConfigurationBody(configuration: configuration),
                    TimeFieldConfiguration() => TimeConfigurationBody(configuration: configuration),
                    AssociationFieldConfiguration() => AssociationReferenceConfigurationBody(
                      configuration: configuration,
                      readOnly: false,
                    ),
                    CompositionFieldConfiguration() => CompositionReferenceConfigurationBody(
                      configuration: configuration,
                      readOnly: false,
                    ),
                    SingleSelectFieldConfiguration() => SingleSelectConfigurationBody(configuration: configuration),
                    MultiSelectFieldConfiguration() => MultiSelectConfigurationBody(configuration: configuration),
                    null => const SizedBox.shrink(),
                  },
                  Row(
                    children: [
                      PlatformFilledButton(
                        label: L10n.of('ADMIN_TOOL.PLATFORM.NEXT'),
                        onPressed: step.valid
                            ? () => context.read<FieldCreatorBloc>().add(const FieldCreatorEvent.goToSecurity())
                            : null,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            secondChild: const SizedBox.shrink(),
            crossFadeState: step is ConfigureSelectedField ? CrossFadeState.showFirst : CrossFadeState.showSecond,
            duration: Durations.medium1,
          ),
        ],
      );
    },
  );
}
