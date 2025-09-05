import 'package:flutter/material.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:shimmer/shimmer.dart';

class ObjectItemSkeleton extends StatelessWidget {
  const ObjectItemSkeleton({
    super.key,
    required this.nameWidth,
    required this.apiNameWidth,
    required this.typeWidth,
    required this.descriptionWidth,
  });

  final double nameWidth;
  final double apiNameWidth;
  final double typeWidth;
  final double descriptionWidth;

  @override
  Widget build(BuildContext context) => Shimmer.fromColors(
    baseColor: AppColorLight.gray4,
    highlightColor: AppColorLight.gray5,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: nameWidth,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            child: Align(alignment: Alignment.centerLeft, child: _buildSkeletonText(80, 20)),
          ),
        ),
        SizedBox(
          width: apiNameWidth,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: _buildSkeletonText(110, 16),
            ),
          ),
        ),
        SizedBox(
          width: typeWidth,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                _buildSkeletonIcon(18, 18),
                const SizedBox(width: 8),
                Expanded(child: _buildSkeletonText(50, 16)),
              ],
            ),
          ),
        ),
        SizedBox(
          width: descriptionWidth,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSkeletonTextExpanded(16),
                  const SizedBox(height: 4),
                  _buildSkeletonText((descriptionWidth - 32) * 0.8, 16),
                  const SizedBox(height: 4),
                  _buildSkeletonText((descriptionWidth - 32) * 0.6, 16),
                  const SizedBox(height: 4),
                  _buildSkeletonText((descriptionWidth - 32) * 0.4, 16),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );

  Widget _buildSkeletonText(double width, double height) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(color: AppColorLight.gray3, borderRadius: BorderRadius.circular(4)),
  );

  Widget _buildSkeletonTextExpanded(double height) => Container(
    height: height,
    decoration: BoxDecoration(color: AppColorLight.gray3, borderRadius: BorderRadius.circular(4)),
  );

  Widget _buildSkeletonIcon(double width, double height) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(color: AppColorLight.gray3, borderRadius: BorderRadius.circular(2)),
  );
}
