import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/ui/checkbox_field.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';

class BaseConfigurationBody extends StatelessWidget {
  const BaseConfigurationBody({super.key, required this.configuration, this.additionalFields = const []});

  final FieldConfiguration configuration;
  final List<Widget> additionalFields;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        spacing: 8,
        children: [
          TextField(
            maxLines: 1,
            maxLength: 64,
            onChanged: (value) => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updateLabel(label: value)),
            decoration: InputDecoration(
              labelText: 'label',
              hintText: 'Enter your text here',
              border: OutlineInputBorder(),
            ),
          ),
          TextField(
            minLines: 3,
            maxLines: 5,
            maxLength: 256,
            onChanged: (value) =>
                context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updateDescription(description: value)),
            decoration: InputDecoration(
              labelText: 'Description',
              hintText: 'Enter your text here',
              alignLabelWithHint: true,
              border: OutlineInputBorder(),
            ),
          ),
          CheckboxField(
            name: 'Required',
            value: configuration.required,
            onChanged: (_) => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.toggleFieldRequired()),
            hint: 'Always require a value in this field in order to save a record',
          ),
          ...additionalFields,
        ],
      ),
    );
  }
}
