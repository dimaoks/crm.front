import 'package:flutter/material.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

class PermissionSetsHeader extends StatelessWidget {
  const PermissionSetsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(color: AppColorLight.pxBackground, borderRadius: BorderRadius.circular(4)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Row(
          spacing: 4,
          children: [
            Expanded(
              child: Text('Role', style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1)),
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
                  Text('Read', style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1)),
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
                  Text('Write', style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
