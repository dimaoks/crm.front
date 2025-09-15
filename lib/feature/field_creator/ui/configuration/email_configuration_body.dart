import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/ui/platform_switch.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/base_configuration_body.dart';

class EmailConfigurationBody extends StatelessWidget {
  const EmailConfigurationBody({super.key, required this.configuration});

  final EmailFieldConfiguration configuration;

  @override
  Widget build(BuildContext context) => BaseConfigurationBody(
    configuration: configuration,
    additionalFields: [
      PlatformSwitch(
        label: 'Unique',
        value: configuration.unique,
        onChanged: configuration.alreadyCreated
            ? null
            : (_) => context.read<FieldCreatorBloc>().add(const FieldCreatorEvent.toggleUnique()),
        hint: 'Do not allow duplicate values.',
      ),
    ],
  );
}
