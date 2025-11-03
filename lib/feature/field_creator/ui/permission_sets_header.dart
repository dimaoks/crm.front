import 'package:flutter/material.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

class PermissionSetsHeader extends StatelessWidget {
  const PermissionSetsHeader({super.key});

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(color: AppColorLight.pxBackground, borderRadius: BorderRadius.circular(4)),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Row(
        spacing: 4,
        children: [
          Expanded(
            child: Text(
              L10n.of('ADMIN_TOOL.PLATFORM.ROLE'),
              style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1),
            ),
          ),
          SizedBox(
            width: 150,
            child: Row(
              children: [
                Checkbox(
                  value: null,
                  onChanged: null,
                  tristate: true,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
                  fillColor: WidgetStateProperty.all(AppColorLight.gray3),
                ),
                Expanded(
                  child: Text(
                    L10n.of('ADMIN_TOOL.PLATFORM.READ'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 150,
            child: Row(
              children: [
                Checkbox(
                  value: null,
                  onChanged: null,
                  tristate: true,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
                  fillColor: WidgetStateProperty.all(AppColorLight.gray3),
                ),
                Expanded(
                  child: Text(
                    L10n.of('ADMIN_TOOL.PLATFORM.WRITE'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
