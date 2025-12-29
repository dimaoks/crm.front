import 'package:flutter/material.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

class TerritoriesHeaderWidget extends StatelessWidget {
  const TerritoriesHeaderWidget({super.key, required this.apiNameWidth, required this.actionsWidth});

  final double apiNameWidth;
  final double actionsWidth;

  @override
  Widget build(BuildContext context) => Container(
    height: 50,
    color: AppColorLight.pxHoverAccent,
    child: Row(
      children: [
        const SizedBox(width: 16),
        Expanded(
          flex: 1,
          child: Text(
            'Territory',
            style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Container(height: 18, width: 2, color: AppColorLight.gray5, margin: const EdgeInsets.only(left: 16, right: 16)),
        Expanded(
          flex: 0,
          child: SizedBox(
            width: apiNameWidth,
            child: Text(
              'API Name',
              style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        Container(height: 18, width: 2, color: AppColorLight.gray5, margin: const EdgeInsets.only(left: 16, right: 16)),
        Expanded(
          flex: 0,
          child: SizedBox(
            width: actionsWidth,
            child: Text(
              'Actions',
              style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    ),
  );
}
