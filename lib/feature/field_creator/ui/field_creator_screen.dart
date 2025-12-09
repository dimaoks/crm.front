import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_divider.dart';
import 'package:platform_admin/common/ui/platform_filled_button.dart';
import 'package:platform_admin/common/ui/platform_outlined_button.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_state.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_step.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/association_reference_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/boolean_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/composition_reference_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/date_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/date_time_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/decimal_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/email_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/integer_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/multi_select_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/phone_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/plain_text_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/rich_text_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/single_select_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/text_area_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/time_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/url_configuration_body.dart';
import 'package:platform_admin/feature/field_creator/ui/permission_set_item.dart';
import 'package:platform_admin/feature/field_creator/ui/permission_sets_header.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/configure_selected_field_body.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/select_field_body.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/set_field_level_security_body.dart';

class FieldCreatorScreen extends StatelessWidget {
  const FieldCreatorScreen({super.key, required this.onFieldCreated, required this.onFieldUpdated});

  final ValueChanged<FieldConfiguration> onFieldCreated;
  final ValueChanged<FieldConfiguration> onFieldUpdated;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: BlocBuilder<FieldCreatorBloc, FieldCreatorState>(
      // buildWhen: (previous, current) =>
      // previous.step != current.step ||
      // !const DeepCollectionEquality().equals(
      //   previous.step.fieldConfiguration?.permissions.values.toList(),
      //   current.step.fieldConfiguration?.permissions.values.toList(),
      // ) ||
      // !const DeepCollectionEquality().equals(previous.filteredPermissions, current.filteredPermissions) ||
      // previous.step.valid != current.step.valid ||
      // previous.sortOrder != current.sortOrder,
      builder: (context, state) {
        final fieldConfiguration = state.step.fieldConfiguration;

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 24, right: 24, top: 24),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      state.step.maybeMap(
                        orElse: () => L10n.of('ADMIN_TOOL.PLATFORM.CREATE_FIELD'),
                        editSelectedField: (step) => L10n.of('ADMIN_TOOL.PLATFORM.EDIT_FIELD'),
                      ),
                      style: GoogleFonts.ibmPlexSans(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColorLight.gray2,
                      ),
                    ),
                  ),
                  PlatformOutlinedButton(
                    label: L10n.of('ADMIN_TOOL.PLATFORM.CANCEL'),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 8),
                  PlatformFilledButton(
                    label: state.step.maybeMap(
                      orElse: () => L10n.of('ADMIN_TOOL.PLATFORM.CREATE'),
                      editSelectedField: (step) => L10n.of('ADMIN_TOOL.PLATFORM.SAVE'),
                    ),
                    onPressed:
                        (state.step is SetFieldLevelSecurity || state.step is EditSelectedField) &&
                            state.step.valid &&
                            fieldConfiguration != null
                        ? () {
                            final callback = state.step.maybeMap(
                              editSelectedField: (step) => onFieldUpdated,
                              orElse: () => onFieldCreated,
                            );
                            callback(fieldConfiguration);
                            Navigator.of(context).pop();
                          }
                        : null,
                  ),
                ],
              ),
            ),

            if (state.fetchingData)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 24, right: 24, top: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        state.step.maybeMap(
                          editSelectedField: (value) => Column(
                            spacing: 16,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                spacing: 16,
                                children: [
                                  Expanded(
                                    child: Text(L10n.of('ADMIN_TOOL.PLATFORM.FIELD_TYPE'), style: AppTypography.pxH2),
                                  ),
                                  Expanded(
                                    child: Row(
                                      children: [
                                        if (state.step.fieldConfiguration?.icon case final icon?)
                                          Padding(
                                            padding: const EdgeInsets.only(right: 4),
                                            child: icon.svg(width: 18, height: 18),
                                          ),
                                        Expanded(
                                          child: Text(
                                            state.step.fieldConfiguration?.name ?? '',
                                            style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const PlatformDivider(),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(L10n.of('ADMIN_TOOL.PLATFORM.CONFIGURATION'), style: AppTypography.pxH2),
                                  const SizedBox(height: 16),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 16),
                                    child: switch (fieldConfiguration) {
                                      PlainTextFieldConfiguration() => PlainTextConfigurationBody(
                                        configuration: fieldConfiguration,
                                      ),
                                      EmailFieldConfiguration() => EmailConfigurationBody(
                                        configuration: fieldConfiguration,
                                      ),
                                      PhoneFieldConfiguration() => PhoneConfigurationBody(
                                        configuration: fieldConfiguration,
                                      ),
                                      UrlFieldConfiguration() => UrlConfigurationBody(
                                        configuration: fieldConfiguration,
                                      ),
                                      TextAreaFieldConfiguration() => TextAreaConfigurationBody(
                                        configuration: fieldConfiguration,
                                      ),
                                      RichTextFieldConfiguration() => RichTextConfigurationBody(
                                        configuration: fieldConfiguration,
                                      ),
                                      IntegerFieldConfiguration() => IntegerConfigurationBody(
                                        configuration: fieldConfiguration,
                                      ),
                                      DecimalFieldConfiguration() => DecimalConfigurationBody(
                                        configuration: fieldConfiguration,
                                      ),
                                      BooleanFieldConfiguration() => BooleanConfigurationBody(
                                        configuration: fieldConfiguration,
                                      ),
                                      DateFieldConfiguration() => DateConfigurationBody(
                                        configuration: fieldConfiguration,
                                      ),
                                      DateTimeFieldConfiguration() => DateTimeConfigurationBody(
                                        configuration: fieldConfiguration,
                                      ),
                                      TimeFieldConfiguration() => TimeConfigurationBody(
                                        configuration: fieldConfiguration,
                                      ),
                                      CompositionFieldConfiguration() => CompositionReferenceConfigurationBody(
                                        configuration: fieldConfiguration,
                                        readOnly: true,
                                      ),
                                      AssociationFieldConfiguration() => AssociationReferenceConfigurationBody(
                                        configuration: fieldConfiguration,
                                        readOnly: true,
                                      ),
                                      SingleSelectFieldConfiguration() => SingleSelectConfigurationBody(
                                        configuration: fieldConfiguration,
                                      ),
                                      MultiSelectFieldConfiguration() => MultiSelectConfigurationBody(
                                        configuration: fieldConfiguration,
                                      ),
                                      null => const SizedBox.shrink(),
                                    },
                                  ),
                                ],
                              ),
                              const PlatformDivider(),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      L10n.of('ADMIN_TOOL.PLATFORM.FIELD_LEVEL_SECURITY'),
                                      style: AppTypography.pxH2,
                                      textAlign: TextAlign.start,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  PermissionSetsHeader(
                                    sortOrder: state.sortOrder,
                                    allReadSelected:
                                        state.filteredPermissions.every(
                                          (permission) =>
                                              state.step.fieldConfiguration?.permissions[permission.id]?.read == true,
                                        ) &&
                                        state.filteredPermissions.isNotEmpty,
                                    allWriteSelected:
                                        state.filteredPermissions.every(
                                          (permission) =>
                                              state.step.fieldConfiguration?.permissions[permission.id]?.write == true,
                                        ) &&
                                        state.filteredPermissions.isNotEmpty,
                                  ),
                                  const SizedBox(height: 4),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    mainAxisSize: MainAxisSize.min,
                                    spacing: 4,
                                    children: state.filteredPermissions
                                        .map(
                                          (permission) => PermissionSetItem(
                                            permissionSet: permission,
                                            fieldPermission: fieldConfiguration?.permissions[permission.id],
                                          ),
                                        )
                                        .toList(),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          orElse: () => const Column(
                            children: [
                              SelectFieldBody(),
                              PlatformDivider(),
                              ConfigureSelectedFieldBody(),
                              PlatformDivider(),
                              SetFieldLevelSecurityBody(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    ),
  );
}
