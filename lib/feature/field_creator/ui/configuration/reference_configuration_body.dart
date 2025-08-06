import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/domain/model/on_delete_action.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/base_configuration_body.dart';

class ReferenceConfigurationBody extends StatefulWidget {
  const ReferenceConfigurationBody({super.key, required this.configuration});

  final ReferenceFieldConfiguration configuration;

  @override
  State<ReferenceConfigurationBody> createState() => _ReferenceConfigurationBodyState();
}

class _ReferenceConfigurationBodyState extends State<ReferenceConfigurationBody> {
  void _updateTargetObject(ObjectMetadata? targetObject) {
    if (targetObject == null) return;
    context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updateTargetObject(targetObject: targetObject));
  }

  void _updateOnDeleteAction(OnDeleteAction? value) {
    if (value != null) {
      context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updateOnDeleteAction(onDeleteAction: value));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BaseConfigurationBody(
      configuration: widget.configuration,
      additionalFields: [
        const SizedBox(height: 16),
        DropdownButtonFormField(
          decoration: const InputDecoration(
            labelText: 'Target Object',
            hintText: 'Select an object',
            border: OutlineInputBorder(),
          ),
          value: widget.configuration.targetObject,
          items: widget.configuration.targetObjects
              .map((object) => DropdownMenuItem<ObjectMetadata>(value: object, child: Text(object.label)))
              .toList(),
          onChanged: _updateTargetObject,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<OnDeleteAction>(
          decoration: const InputDecoration(labelText: 'On Delete Action', border: OutlineInputBorder()),
          value: widget.configuration.onDeleteAction,
          items: OnDeleteAction.values
              .map((action) => DropdownMenuItem<OnDeleteAction>(value: action, child: Text(action.name)))
              .toList(),
          onChanged: _updateOnDeleteAction,
        ),
      ],
    );
  }
}
