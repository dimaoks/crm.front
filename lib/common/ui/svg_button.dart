import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';

class SvgButton extends StatelessWidget {
  const SvgButton({super.key, required this.svgImage, this.onPressed, this.border = const Border(), this.svgActiveColor});

  final SvgGenImage svgImage;
  final VoidCallback? onPressed;
  final Border border;
  final Color? svgActiveColor;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: BorderRadius.circular(7),
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(7), border: border),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        height: 32,
        child: svgImage.svg(
          width: 24,
          height: 24,
          colorFilter: onPressed == null
              ? const ColorFilter.mode(AppColorLight.pxDisabled, BlendMode.srcIn)
              : ColorFilter.mode(svgActiveColor ?? AppColorLight.pxAction, BlendMode.srcIn),
        ),
      ),
    ),
  );
}
