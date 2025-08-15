import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_filled_button.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_state.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_step.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/boolean_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/date_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/date_time_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/decimal_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/email_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/integer_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/multi_select_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/phone_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/plain_text_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/reference_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/rich_text_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/single_select_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/text_area_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/time_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/url_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/step_title.dart';

class ConfigureSelectedFieldBody extends StatelessWidget {
  const ConfigureSelectedFieldBody({super.key});

  bool buildWhen(FieldCreatorState previous, FieldCreatorState current) {
    return previous.step.fieldConfiguration != current.step.fieldConfiguration ||
        previous.step != current.step ||
        DeepCollectionEquality().equals(
          previous.step.fieldConfiguration?.errors,
          current.step.fieldConfiguration?.errors,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FieldCreatorBloc, FieldCreatorState>(
      buildWhen: buildWhen,
      builder: (context, state) {
        final step = state.step;
        final configuration = step.fieldConfiguration;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 8),
            StepTitle(
              title: 'Configuration',
              stepNumber: '2',
              disabled: step is! ConfigureSelectedField,
              filled: step is SetFieldLevelSecurity,
              onEdit: () => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.editFieldConfiguration()),
            ),
            SizedBox(height: 16),
            AnimatedCrossFade(
              firstChild: Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  spacing: 16,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Custom field details',
                      style: AppTypography.pxH2.copyWith(color: AppColorLight.gray2),
                      textAlign: TextAlign.start,
                    ),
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
                      ReferenceFieldConfiguration() => ReferenceConfigurationBody(configuration: configuration),
                      SingleSelectFieldConfiguration() => SingleSelectConfigurationBody(configuration: configuration),
                      MultiSelectFieldConfiguration() => MultiSelectConfigurationBody(configuration: configuration),
                      null => SizedBox.shrink(),
                    },
                    Align(
                      alignment: Alignment.centerLeft,
                      child: PlatformFilledButton(
                        label: 'Next',
                        onPressed: step.valid
                            ? () => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.goToSecurity())
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
              secondChild: SizedBox.shrink(),
              crossFadeState: step is ConfigureSelectedField ? CrossFadeState.showFirst : CrossFadeState.showSecond,
              duration: Durations.medium1,
            ),
          ],
        );
      },
    );
  }
}
