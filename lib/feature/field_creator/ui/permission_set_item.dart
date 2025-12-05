import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/domain/model/field_permission.dart';
import 'package:platform_admin/domain/model/permission_set.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';

class PermissionSetItem extends StatelessWidget {
  const PermissionSetItem({super.key, required this.permissionSet, required this.fieldPermission});

  final PermissionSet permissionSet;
  final FieldPermission? fieldPermission;

  @override
  Widget build(BuildContext context) {
    final write = fieldPermission?.write ?? false;
    final read = fieldPermission?.read ?? false;

    return DecoratedBox(
      decoration: BoxDecoration(color: AppColorLight.pxBackground, borderRadius: BorderRadius.circular(4)),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Row(
          spacing: 4,
          children: [
            Expanded(
              child: Text(permissionSet.label, style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1)),
            ),
            DecoratedBox(
              decoration: read
                  ? BoxDecoration(
                      color: AppColorLight.foregroundWhite,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: const Color(0x1A111111)),
                      boxShadow: const [BoxShadow(color: Color(0x1A536BFF), blurRadius: 1, offset: Offset(0, 1))],
                    )
                  : const BoxDecoration(),
              child: SizedBox(
                width: 150,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: Checkbox(
                        value: read,
                        onChanged: (_) => context.read<FieldCreatorBloc>().add(
                          FieldCreatorEvent.toggleReadPermission(permissionSet.id),
                        ),
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                        fillColor: WidgetStateProperty.resolveWith((states) {
                          if (states.contains(WidgetState.selected)) {
                            return AppColorLight.pxAction;
                          }
                          return AppColorLight.pxBackground;
                        }),
                        side: const BorderSide(color: AppColorLight.gray3),
                        checkColor: AppColorLight.foregroundWhite,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        L10n.of('ADMIN_TOOL.PLATFORM.READ'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              width: 150,
              child: DecoratedBox(
                decoration: write
                    ? BoxDecoration(
                        color: AppColorLight.foregroundWhite,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: const Color(0x1A111111)),
                        boxShadow: const [BoxShadow(color: Color(0x1A536BFF), blurRadius: 1, offset: Offset(0, 1))],
                      )
                    : const BoxDecoration(),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: Checkbox(
                        value: write,
                        onChanged: (_) => context.read<FieldCreatorBloc>().add(
                          FieldCreatorEvent.toggleWritePermission(permissionSet.id),
                        ),
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                        fillColor: WidgetStateProperty.resolveWith((states) {
                          if (states.contains(WidgetState.selected)) {
                            return AppColorLight.pxAction;
                          }
                          return AppColorLight.pxBackground;
                        }),
                        side: const BorderSide(color: AppColorLight.gray3),
                        checkColor: AppColorLight.foregroundWhite,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        L10n.of('ADMIN_TOOL.PLATFORM.WRITE'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
