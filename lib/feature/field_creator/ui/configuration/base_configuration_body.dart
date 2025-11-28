import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_divider.dart';
import 'package:platform_admin/common/ui/platform_text_field_with_label.dart';
import 'package:platform_admin/domain/model/field.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';

class BaseConfigurationBody extends StatefulWidget {
  const BaseConfigurationBody({super.key, required this.configuration, this.additionalFields = const []});

  final FieldConfiguration configuration;
  final List<Widget> additionalFields;

  @override
  State<BaseConfigurationBody> createState() => _BaseConfigurationBodyState();
}

class _BaseConfigurationBodyState extends State<BaseConfigurationBody> {
  late final TextEditingController _apiNameController = TextEditingController(text: widget.configuration.apiName);

  @override
  void dispose() {
    _apiNameController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant BaseConfigurationBody oldWidget) {
    if (_apiNameController.text != widget.configuration.apiName) {
      _apiNameController.text = widget.configuration.apiName;
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) => Column(
    spacing: 16,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      PlatformTextFieldWithLabel(
        label: L10n.of('ADMIN_TOOL.PLATFORM.LABEL'),
        required: true,
        maxLength: 60,
        initialValue: widget.configuration.label,
        hasError: widget.configuration.errors[Field.label] ?? false,
        onChanged: (value) => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updateLabel(label: value)),
      ),
      PlatformTextFieldWithLabel(
        label: L10n.of('ADMIN_TOOL.PLATFORM.API_NAME'),
        readOnly: true,
        canCopy: true,
        notificationMessage: L10n.of('ADMIN_TOOL.PLATFORM.API_NAME_COPIED'),
        controller: _apiNameController,
      ),
      PlatformTextFieldWithLabel(
        label: L10n.of('ADMIN_TOOL.PLATFORM.DESCRIPTION'),
        minLines: 4,
        maxLines: 16,
        maxLength: 4096,
        initialValue: widget.configuration.description,
        onChanged: (value) =>
            context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updateDescription(description: value)),
      ),
      // PlatformSwitch(
      //   label: 'Required',
      //   value: widget.configuration.required,
      //   onChanged: (_) {
      //     if (widget.configuration.alreadyCreated) return;
      //     context.read<FieldCreatorBloc>().add(const FieldCreatorEvent.toggleFieldRequired());
      //   },
      //   hint: 'Always require a value in this field in order to save a record',
      // ),
      if (widget.additionalFields.isNotEmpty) const PlatformDivider(),
      if (widget.additionalFields.isNotEmpty)
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            Text(
              L10n.of('ADMIN_TOOL.PLATFORM.FIELD_SPECIFIC_VALUES'),
              style: AppTypography.pxH2.copyWith(color: AppColorLight.gray2),
            ),
            ...widget.additionalFields,
          ],
        ),
    ],
  );
}
