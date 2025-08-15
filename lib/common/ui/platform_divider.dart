import 'package:flutter/material.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';

class PlatformDivider extends StatelessWidget {
  const PlatformDivider({super.key, this.height = 3, this.thickness = 3});

  final double height;
  final double thickness;

  @override
  Widget build(BuildContext context) {
    return Divider(height: height, thickness: thickness, color: AppColorLight.pxBackground);
  }
}
