import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/localization/l10n.dart';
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
      PlatformPicklistField(
        label: L10n.of('ADMIN_TOOL.PLATFORM.VALUES'),
        items: configuration.picklists,
        alreadyCreated: configuration.alreadyCreated,
        required: true,
        hasDefault: false,
        value: configuration.picklist,
        onChanged: (value) => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updatePicklist(picklist: value)),
        onAddPicklistOption: (value) =>
            context.read<FieldCreatorBloc>().add(FieldCreatorEvent.addPicklistOption(option: value)),
        onRemovePicklistOption: (value) =>
            context.read<FieldCreatorBloc>().add(FieldCreatorEvent.removePicklistOption(option: value)),
        emptyListPlaceholder: L10n.of('ADMIN_TOOL.PLATFORM.EMPTY_LIST_PLACEHOLDER'),
      ),
    ],
  );
}
