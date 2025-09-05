import 'package:flutter/material.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

class PlatformFilledButton extends StatelessWidget {
  const PlatformFilledButton({super.key, required this.label, this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null;

    return Material(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: isEnabled ? AppColorLight.pxAction : AppColorLight.pxDisabled),
      ),
      clipBehavior: Clip.antiAlias,
      color: isEnabled ? AppColorLight.pxAction : AppColorLight.pxDisabled,
      child: InkWell(
        onTap: onPressed,
        child: DecoratedBox(
          decoration: BoxDecoration(
            boxShadow: isEnabled
                ? [
                    const BoxShadow(
                      offset: Offset(0, 4),
                      blurRadius: 4,
                      spreadRadius: 0,
                      color: AppColorLight.white25,
                      blurStyle: BlurStyle.inner,
                    ),
                    const BoxShadow(
                      offset: Offset(0, 2),
                      blurRadius: 0,
                      spreadRadius: 0,
                      color: Color(0xFF006DFF),
                      blurStyle: BlurStyle.inner,
                    ),
                    const BoxShadow(
                      offset: Offset(-2, 0),
                      blurRadius: 0,
                      spreadRadius: 0,
                      color: Color(0xFF006DFF),
                      blurStyle: BlurStyle.inner,
                    ),
                    const BoxShadow(
                      offset: Offset(2, 0),
                      blurRadius: 0,
                      spreadRadius: 0,
                      color: Color(0xFF006DFF),
                      blurStyle: BlurStyle.inner,
                    ),
                  ]
                : [],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
            child: Text(label, style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.foregroundWhite)),
          ),
        ),
      ),
    );
  }
}
