import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_state.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_step.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/configure_selected_field_body.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/preview_body.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/select_field_body.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/set_field_level_security_body.dart';

class FieldCreatorScreen extends StatelessWidget {
  const FieldCreatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocSelector<FieldCreatorBloc, FieldCreatorState, FieldCreatorStep>(
        selector: (state) => state.step,
        builder: (context, step) => AnimatedSwitcher(
          duration: Durations.medium3,
          child: switch (step) {
            SelectField() => const SelectFieldBody(),
            ConfigureSelectedField(:final fieldConfiguration) => ConfigureSelectedFieldBody(
              configuration: fieldConfiguration,
            ),
            SetFieldLevelSecurity(:final fieldConfiguration) => SetFieldLevelSecurityBody(
              configuration: fieldConfiguration,
            ),
            PreviewFieldConfiguration(:final fieldConfiguration) => PreviewBody(configuration: fieldConfiguration),
          },
        ),
      ),
    );
  }
}
