import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

class AddButton extends StatelessWidget {
  const AddButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(7),
    onTap: onPressed,
    child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: AppColorLight.pxAction),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      height: 32,
      child: Row(
        spacing: 4,
        children: [
          Assets.icons.plus.svg(width: 24, height: 24),
          Text(
            L10n.of('ADMIN_TOOL.PLATFORM.ADD'),
            style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.pxAction),
          ),
        ],
      ),
    ),
  );
}
