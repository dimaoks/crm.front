import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/domain/model/field_configuration_stepper_state.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_state.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_step.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/boolean_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/date_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/date_time_configuration_body.dart';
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

class ConfigureSelectedFieldBody extends StatelessWidget {
  const ConfigureSelectedFieldBody({super.key});

  bool buildWhen(FieldCreatorState previous, FieldCreatorState current) {
    return previous.step.fieldConfiguration != current.step.fieldConfiguration || previous.step != current.step;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FieldCreatorBloc, FieldCreatorState>(
      buildWhen: buildWhen,
      builder: (context, state) {
        final step = state.step;
        final configuration = step.fieldConfiguration;
        final stepState = step is ConfigureSelectedField
            ? FieldConfigurationStepperState.editable
            : step is SelectField || configuration == null
            ? FieldConfigurationStepperState.inactive
            : FieldConfigurationStepperState.filled;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: switch (stepState) {
            FieldConfigurationStepperState.editable => _EditView(configuration: configuration),
            FieldConfigurationStepperState.inactive => const _InactiveView(),
            FieldConfigurationStepperState.filled => _PreviewView(configuration: configuration),
          },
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
    final configuration = this.configuration;
    if (configuration == null) return SizedBox.shrink();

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
                  child: Text('Configure Selected Field', style: textTheme.titleLarge?.copyWith(color: Colors.black)),
                ),
                TextButton(
                  onPressed: () => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.goToSecurity()),
                  child: const Text('Save'),
                ),
              ],
            ),
            SizedBox(height: 16),
            AnimatedSwitcher(
              duration: Durations.medium3,
              child: switch (configuration) {
                PlainTextFieldConfiguration() => PlainTextConfigurationBody(configuration: configuration),
                EmailFieldConfiguration() => EmailConfigurationBody(configuration: configuration),
                PhoneFieldConfiguration() => PhoneConfigurationBody(configuration: configuration),
                UrlFieldConfiguration() => UrlConfigurationBody(configuration: configuration),
                TextAreaFieldConfiguration() => TextAreaConfigurationBody(configuration: configuration),
                RichTextFieldConfiguration() => RichTextConfigurationBody(configuration: configuration),
                IntegerFieldConfiguration() => IntegerConfigurationBody(configuration: configuration),
                BooleanFieldConfiguration() => BooleanConfigurationBody(configuration: configuration),
                DateFieldConfiguration() => DateConfigurationBody(configuration: configuration),
                DateTimeFieldConfiguration() => DateTimeConfigurationBody(configuration: configuration),
                TimeFieldConfiguration() => TimeConfigurationBody(configuration: configuration),
                ReferenceFieldConfiguration() => ReferenceConfigurationBody(configuration: configuration),
                SingleSelectFieldConfiguration() => SingleSelectConfigurationBody(configuration: configuration),
                MultiSelectFieldConfiguration() => MultiSelectConfigurationBody(configuration: configuration),
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewView extends StatelessWidget {
  const _PreviewView({required this.configuration});

  final FieldConfiguration? configuration;

  @override
  Widget build(BuildContext context) {
    final conf = configuration;
    if (conf == null) return Text('Unknown Field');

    final textTheme = Theme.of(context).textTheme;

    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                spacing: 8,
                children: [
                  Row(
                    children: [
                      SizedBox(width: 100, child: Text('Field', style: textTheme.titleMedium)),
                      Text(conf.label, style: textTheme.bodyMedium),
                    ],
                  ),
                  Row(
                    children: [
                      SizedBox(width: 100, child: Text('API Name', style: textTheme.titleMedium)),
                      Text(conf.apiName, style: textTheme.bodyMedium),
                    ],
                  ),
                  Row(
                    children: [
                      SizedBox(width: 100, child: Text('Description', style: textTheme.titleMedium)),
                      Text(conf.description, style: textTheme.bodyMedium),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.editFieldConfiguration()),
              icon: const Icon(Icons.edit),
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
            Text('Configure Selected Field', style: textTheme.titleLarge?.copyWith(color: Colors.grey.shade500)),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Please select a field type to configure.',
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
