import 'package:flutter/material.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/email_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/phone_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/plain_text_configuration_body.dart';

class ConfigureSelectedFieldBody extends StatelessWidget {
  const ConfigureSelectedFieldBody({super.key, required this.configuration});

  final FieldConfiguration configuration;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: Durations.medium3,
      child: switch (configuration) {
        PlainTextFieldConfiguration() => PlainTextConfigurationBody(
          configuration: configuration as PlainTextFieldConfiguration,
        ),
        EmailFieldConfiguration() => EmailConfigurationBody(configuration: configuration as EmailFieldConfiguration),
        PhoneFieldConfiguration() => PhoneConfigurationBody(configuration: configuration as PhoneFieldConfiguration),
      },
    );
  }
}
