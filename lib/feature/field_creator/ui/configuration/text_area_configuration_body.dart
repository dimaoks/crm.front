import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/ui/platform_text_field_with_label.dart';
import 'package:platform_admin/domain/model/field.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/base_configuration_body.dart';

class TextAreaConfigurationBody extends StatelessWidget {
  const TextAreaConfigurationBody({super.key, required this.configuration});

  final TextAreaFieldConfiguration configuration;

  @override
  Widget build(BuildContext context) => BaseConfigurationBody(
    configuration: configuration,
    additionalFields: [
      PlatformTextFieldWithLabel(
        label: L10n.of('ADMIN_TOOL.PLATFORM.MAX_LENGTH'),
        required: false,
        readOnly: configuration.alreadyCreated,
        initialValue: configuration.maxLength?.toString() ?? '',
        hasError: configuration.errors[Field.maxLength] ?? false,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: (value) => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updateMaxLength(maxLength: value)),
      ),
    ],
  );
}
