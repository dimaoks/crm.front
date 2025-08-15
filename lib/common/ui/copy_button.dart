import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';

class CopyButton extends StatelessWidget {
  const CopyButton({super.key, required this.textToCopy});

  final String textToCopy;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(7),
      onTap: () => Clipboard.setData(ClipboardData(text: textToCopy)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          border: Border.all(color: AppColorLight.pxAction),
        ),
        width: 40,
        height: 32,
        child: Center(child: Assets.icons.copy.svg(width: 24, height: 24)),
      ),
    );
  }
}
