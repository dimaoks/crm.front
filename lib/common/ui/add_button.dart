import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

class AddButton extends StatelessWidget {
  const AddButton({super.key, required this.text, required this.onPressed, this.border = const Border()});

  final String text;
  final VoidCallback onPressed;
  final Border border;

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
        child: Row(
          spacing: 4,
          children: [
            Assets.icons.plus.svg(width: 24, height: 24),
            Text(text, style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.pxAction)),
          ],
        ),
      ),
    ),
  );
}
