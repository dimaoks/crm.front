import 'package:flutter/material.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

class PlatformOutlinedButton extends StatelessWidget {
  const PlatformOutlinedButton({super.key, required this.label, this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null;

    return Material(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: isEnabled ? AppColorLight.pxAction : AppColorLight.pxDisabled, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      color: isEnabled ? AppColorLight.foregroundWhite : Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
          child: Text(
            label,
            style: AppTypography.pxBodyMedium.copyWith(
              color: isEnabled ? AppColorLight.pxAction : AppColorLight.pxDisabled,
            ),
          ),
        ),
      ),
    );
  }
}
