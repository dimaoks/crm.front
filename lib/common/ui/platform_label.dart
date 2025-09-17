import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

class PlatformLabel extends StatelessWidget {
  const PlatformLabel({super.key, required this.text, this.onRemove, this.isDefault = false});

  final String text;
  final bool isDefault;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.only(top: 3, bottom: 3, right: 3),
    decoration: BoxDecoration(color: const Color(0x33006DFF), borderRadius: BorderRadius.circular(200)),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        Flexible(
          child: Padding(
            padding: EdgeInsets.only(left: 12, right: onRemove == null ? 9 : 0),
            child: Wrap(
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: text,
                        style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1),
                      ),
                      if (isDefault)
                        TextSpan(
                          text: ' (default)',
                          style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray3),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (onRemove != null)
          GestureDetector(onTap: onRemove, child: Assets.icons.minusCircle.svg(width: 18, height: 18)),
      ],
    ),
  );
}
