import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_dropdown_field.dart';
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
    if (value == null) return;
    context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updateOnDeleteAction(onDeleteAction: value));
  }

  @override
  Widget build(BuildContext context) {
    return BaseConfigurationBody(
      configuration: widget.configuration,
      additionalFields: [
        PlatformDropdownField<ObjectMetadata>(
          items: widget.configuration.targetObjects,
          hintText: 'Select an option',
          label: 'Target object',
          required: true,
          onChanged: _updateTargetObject,
          itemBuilder: (item) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            child: Text(item.label, style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1)),
          ),
          labelBuilder: (item) => item?.label,
          // headerBuilder: (context) => Padding(
          //   padding: const EdgeInsets.all(4),
          //   child: PlatformSearchTextField(
          //     onChanged: (value) => setState(() {
          //       items = _items.where((item) => item.toLowerCase().contains(value.toLowerCase())).toList();
          //     }),
          //   ),
          // ),
        ),
        PlatformDropdownField<OnDeleteAction>(
          items: OnDeleteAction.values,
          hintText: 'Select an option',
          label: 'On Delete Action',
          required: true,
          onChanged: _updateOnDeleteAction,
          itemBuilder: (item) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            child: Text(item.name, style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1)),
          ),
          labelBuilder: (item) => item?.name,
        ),
      ],
    );
  }
}
