import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/ui/checkbox_field.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/base_configuration_body.dart';

class EmailConfigurationBody extends StatelessWidget {
  const EmailConfigurationBody({super.key, required this.configuration});

  final EmailFieldConfiguration configuration;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leading: BackButton(onPressed: () => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.cancel())),
        title: const Text('Configure Properties'),
        actions: [
          TextButton(
            onPressed: () => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.goToSecurity()),
            child: const Text('Next'),
          ),
        ],
      ),
      body: BaseConfigurationBody(
        configuration: configuration,
        additionalFields: [
          CheckboxField(
            name: 'Unique',
            value: configuration.unique,
            onChanged: (_) => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.toggleUnique()),
            hint: 'Do not allow duplicate values.',
          ),
        ],
      ),
    );
  }
}
