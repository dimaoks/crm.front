import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

enum PlatformFilledButtonColorScheme {
  blue,
  black;

  Color get color => switch (this) {
    PlatformFilledButtonColorScheme.blue => AppColorLight.pxAction,
    PlatformFilledButtonColorScheme.black => Colors.black,
  };

  List<BoxShadow> get boxShadow => switch (this) {
    PlatformFilledButtonColorScheme.blue => [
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
    ],

    PlatformFilledButtonColorScheme.black => [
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
        color: Color(0xFF000000),
        blurStyle: BlurStyle.inner,
      ),
      const BoxShadow(
        offset: Offset(-2, 0),
        blurRadius: 0,
        spreadRadius: 0,
        color: Color(0xFF000000),
        blurStyle: BlurStyle.inner,
      ),
      const BoxShadow(
        offset: Offset(2, 0),
        blurRadius: 0,
        spreadRadius: 0,
        color: Color(0xFF000000),
        blurStyle: BlurStyle.inner,
      ),
    ],
  };
}

class PlatformFilledButton extends StatelessWidget {
  const PlatformFilledButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.colorScheme = PlatformFilledButtonColorScheme.blue,
  });

  final String label;
  final SvgGenImage? icon;
  final VoidCallback? onPressed;
  final PlatformFilledButtonColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null;

    return Material(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: isEnabled ? colorScheme.color : AppColorLight.pxDisabled),
      ),
      clipBehavior: Clip.antiAlias,
      color: isEnabled ? colorScheme.color : AppColorLight.pxDisabled,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          constraints: const BoxConstraints(minWidth: 52),
          alignment: Alignment.center,
          decoration: BoxDecoration(boxShadow: isEnabled ? colorScheme.boxShadow : []),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 4,
              children: [
                if (icon != null) ...[
                  Assets.icons.plus.svg(
                    width: 18,
                    height: 18,
                    colorFilter: const ColorFilter.mode(AppColorLight.foregroundWhite, BlendMode.srcIn),
                  ),
                ],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.foregroundWhite),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
