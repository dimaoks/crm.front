import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/ui/platform_divider.dart';
import 'package:platform_admin/common/ui/platform_filled_button.dart';
import 'package:platform_admin/common/ui/platform_outlined_button.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_state.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_step.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/configure_selected_field_body.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/select_field_body.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/set_field_level_security_body.dart';

class FieldCreatorScreen extends StatelessWidget {
  const FieldCreatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Create a field',
                      style: GoogleFonts.ibmPlexSans(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColorLight.gray2,
                      ),
                    ),
                  ),
                  PlatformOutlinedButton(
                    label: 'Cancel',
                    onPressed: () {
                      // Handle cancel button press
                    },
                  ),
                  const SizedBox(width: 8),
                  BlocBuilder<FieldCreatorBloc, FieldCreatorState>(
                    buildWhen: (previous, current) => previous.step != current.step,
                    builder: (context, state) => PlatformFilledButton(
                      label: 'Create',
                      onPressed: state.step is SetFieldLevelSecurity && state.step.valid ? () {} : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              SelectFieldBody(),
              PlatformDivider(),
              ConfigureSelectedFieldBody(),
              PlatformDivider(),
              SetFieldLevelSecurityBody(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
