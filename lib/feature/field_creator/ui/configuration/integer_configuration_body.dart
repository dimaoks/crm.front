import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/base_configuration_body.dart';

class IntegerConfigurationBody extends StatelessWidget {
  const IntegerConfigurationBody({super.key, required this.configuration});

  final IntegerFieldConfiguration configuration;

  @override
  Widget build(BuildContext context) => BaseConfigurationBody(
    configuration: configuration,
    additionalFields: [
      TextFormField(
        maxLines: 1,
        initialValue: configuration.minValue.toString(),
        readOnly: configuration.alreadyCreated,
        onChanged: (value) => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updateMinValue(minValue: value)),
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: const InputDecoration(
          labelText: 'Min Value',
          hintText: 'Enter your min value here',
          alignLabelWithHint: true,
          border: OutlineInputBorder(),
        ),
      ),
    ],
  );
}
