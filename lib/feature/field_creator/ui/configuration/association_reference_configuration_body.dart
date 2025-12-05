import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_dropdown_field.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/domain/model/reference_type_policy.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/base_configuration_body.dart';

class AssociationReferenceConfigurationBody extends StatefulWidget {
  const AssociationReferenceConfigurationBody({super.key, required this.configuration, required this.readOnly});

  final AssociationFieldConfiguration configuration;
  final bool readOnly;

  @override
  State<AssociationReferenceConfigurationBody> createState() => _AssociationReferenceConfigurationBodyState();
}

class _AssociationReferenceConfigurationBodyState extends State<AssociationReferenceConfigurationBody> {
  void _updateTargetObject(ObjectMetadata? targetObject) {
    if (targetObject == null) return;
    context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updateTargetObject(targetObject: targetObject));
  }

  void _updateOnDeleteAction(ReferenceTypePolicy? value) {
    if (value == null) return;
    context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updateReferencePolicy(policy: value));
  }

  @override
  Widget build(BuildContext context) => BaseConfigurationBody(
    configuration: widget.configuration,
    additionalFields: [
      PlatformDropdownField<ObjectMetadata>(
        items: widget.configuration.targetObjects,
        hintText: L10n.of('ADMIN_TOOL.PLATFORM.SELECT_OPTION'),
        label: L10n.of('ADMIN_TOOL.PLATFORM.TARGET_OBJECT'),
        required: widget.readOnly ? false : true,
        readOnly: widget.readOnly,
        value: widget.configuration.targetObject,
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
      PlatformDropdownField<ReferenceTypePolicy>(
        items: ReferenceTypePolicy.availablePolicies,
        value: widget.configuration.policy,
        hintText: L10n.of('ADMIN_TOOL.PLATFORM.SELECT_OPTION'),
        label: L10n.of('ADMIN_TOOL.PLATFORM.POLICY'),
        required: widget.readOnly ? false : true,
        readOnly: widget.readOnly,
        onChanged: _updateOnDeleteAction,
        itemBuilder: (item) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          child: Text(item.translate, style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1)),
        ),
        labelBuilder: (item) => item?.translate,
      ),
    ],
  );
}
