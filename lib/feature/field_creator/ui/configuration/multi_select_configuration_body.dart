import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/ui/platform_picklist_filed.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/base_configuration_body.dart';

class MultiSelectConfigurationBody extends StatelessWidget {
  const MultiSelectConfigurationBody({super.key, required this.configuration});

  final MultiSelectFieldConfiguration configuration;

  @override
  Widget build(BuildContext context) => BaseConfigurationBody(
    configuration: configuration,
    additionalFields: [
      IgnorePointer(
        ignoring: configuration.alreadyCreated,
        child: PlatformPicklistField(
          label: 'Values',
          items: configuration.values,
          required: true,
          hasDefault: false,
          value: configuration.picklist,
          onChanged: (value) => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updatePicklist(picklist: value)),
          onAddPicklistOption: (value) =>
              context.read<FieldCreatorBloc>().add(FieldCreatorEvent.addPicklistOption(option: value)),
          onRemovePicklistOption: (value) =>
              context.read<FieldCreatorBloc>().add(FieldCreatorEvent.removePicklistOption(option: value)),
          emptyListPlaceholder: 'The list is empty. Start by adding a new value.',
        ),
      ),
    ],
  );
}
