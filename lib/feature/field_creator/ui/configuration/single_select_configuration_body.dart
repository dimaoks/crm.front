import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/ui/platform_picklist_filed.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/base_configuration_body.dart';

class SingleSelectConfigurationBody extends StatefulWidget {
  const SingleSelectConfigurationBody({super.key, required this.configuration});

  final SingleSelectFieldConfiguration configuration;

  @override
  State<SingleSelectConfigurationBody> createState() => _SingleSelectConfigurationBodyState();
}

class _SingleSelectConfigurationBodyState extends State<SingleSelectConfigurationBody> {
  late bool useGlobalPicklist;
  late TextEditingController _valuesController;

  @override
  void initState() {
    super.initState();

    useGlobalPicklist = false;
    _valuesController = TextEditingController(text: '');
  }

  @override
  void dispose() {
    _valuesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BaseConfigurationBody(
    configuration: widget.configuration,
    additionalFields: [
      PlatformPicklistField(
        label: L10n.of('ADMIN_TOOL.PLATFORM.VALUES'),
        items: widget.configuration.picklists,
        alreadyCreated: widget.configuration.alreadyCreated,
        required: true,
        hasDefault: true,
        value: widget.configuration.picklist,
        onChanged: (value) => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updatePicklist(picklist: value)),
        onAddPicklistOption: (value) =>
            context.read<FieldCreatorBloc>().add(FieldCreatorEvent.addPicklistOption(option: value)),
        onRemovePicklistOption: (value) =>
            context.read<FieldCreatorBloc>().add(FieldCreatorEvent.removePicklistOption(option: value)),
        emptyListPlaceholder: L10n.of('ADMIN_TOOL.PLATFORM.SINGLE_VALUE_HINT'),
      ),
    ],
  );
}
