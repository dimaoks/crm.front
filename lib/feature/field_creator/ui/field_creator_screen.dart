import 'package:flutter/material.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/configure_selected_field_body.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/select_field_body.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/set_field_level_security_body.dart';

class FieldCreatorScreen extends StatelessWidget {
  const FieldCreatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          spacing: 8,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [SelectFieldBody(), ConfigureSelectedFieldBody(), SetFieldLevelSecurityBody()],
        ),
      ),
    );
  }
}
