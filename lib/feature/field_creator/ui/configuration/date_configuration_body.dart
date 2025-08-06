import 'package:flutter/material.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/base_configuration_body.dart';

class DateConfigurationBody extends StatelessWidget {
  const DateConfigurationBody({super.key, required this.configuration});

  final DateFieldConfiguration configuration;

  @override
  Widget build(BuildContext context) {
    return BaseConfigurationBody(configuration: configuration);
  }
}
