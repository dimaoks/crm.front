import 'package:flutter/material.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/base_configuration_body.dart';

class PlainTextConfigurationBody extends StatelessWidget {
  const PlainTextConfigurationBody({super.key, required this.configuration});

  final PlainTextFieldConfiguration configuration;

  @override
  Widget build(BuildContext context) => BaseConfigurationBody(
    configuration: configuration,
    // additionalFields: [
    //   PlatformTextField(
    //     label: L10n.of('ADMIN_TOOL.PLATFORM.MAX_LENGTH'),
    //     required: false,
    //     readOnly: configuration.alreadyCreated,
    //     initialValue: configuration.maxLength?.toString() ?? '',
    //     hasError: configuration.errors[Field.maxLength] ?? false,
    //     keyboardType: TextInputType.number,
    //     inputFormatters: [MaxValueInputFormatter(1000000)],
    //     onChanged: (value) => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updateMaxLength(maxLength: value)),
    //   ),
    // ],
  );
}
