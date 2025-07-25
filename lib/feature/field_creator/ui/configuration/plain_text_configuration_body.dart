import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/base_configuration_body.dart';

class PlainTextConfigurationBody extends StatelessWidget {
  const PlainTextConfigurationBody({super.key, required this.configuration});

  final PlainTextFieldConfiguration configuration;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leading: BackButton(onPressed: () => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.cancel())),
        title: const Text('Configure Properties'),
        actions: [
          TextButton(
            onPressed: () => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.goToSecurity()),
            child: const Text('Next'),
          ),
        ],
      ),
      body: BaseConfigurationBody(
        configuration: configuration,
        additionalFields: [
          TextFormField(
            maxLines: 1,
            initialValue: configuration.maxLength.toString(),
            onChanged: (value) =>
                context.read<FieldCreatorBloc>().add(FieldCreatorEvent.updateMaxLength(maxLength: value)),
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              labelText: 'Length',
              hintText: 'Enter your length here',
              alignLabelWithHint: true,
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }
}
