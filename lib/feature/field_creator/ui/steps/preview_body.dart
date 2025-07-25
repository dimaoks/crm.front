import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interactive_json_preview/interactive_json_preview.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';

class PreviewBody extends StatelessWidget {
  const PreviewBody({super.key, required this.configuration});

  final FieldConfiguration configuration;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.cancel())),
        title: const Text('Preview'),
        centerTitle: false,
      ),
      body: InteractiveJsonPreview(data: configuration.toJson()),
    );
  }
}
