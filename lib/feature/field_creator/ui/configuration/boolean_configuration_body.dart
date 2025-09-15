import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/ui/platform_switch.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/base_configuration_body.dart';

class BooleanConfigurationBody extends StatelessWidget {
  const BooleanConfigurationBody({super.key, required this.configuration});

  final BooleanFieldConfiguration configuration;

  @override
  Widget build(BuildContext context) => BaseConfigurationBody(
    configuration: configuration,
    additionalFields: [
      PlatformSwitch(
        label: 'Default Value',
        value: configuration.defaultValue,
        onChanged: configuration.alreadyCreated
            ? null
            : (_) => context.read<FieldCreatorBloc>().add(const FieldCreatorEvent.toggleDefaultValue()),
        hint: 'Set the default value for the field.',
      ),
    ],
  );
}
