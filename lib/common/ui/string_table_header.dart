import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_text_field.dart';
import 'package:platform_admin/domain/model/sort_order.dart';

class StringTableHeader extends StatelessWidget {
  const StringTableHeader({
    super.key,
    required this.title,
    required this.width,
    required this.onSearchChanged,
    required this.onSortChanged,
    this.sortOrder = SortOrder.ascending,
  });

  final String title;
  final double width;
  final SortOrder sortOrder;

  final ValueChanged<String> onSearchChanged;
  final ValueChanged<SortOrder> onSortChanged;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: InkWell(
      onTap: () => onSortChanged(sortOrder.toggle()),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              spacing: 8,
              children: [
                Flexible(
                  child: Text(title, style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray2)),
                ),
                AnimatedRotation(
                  turns: sortOrder == SortOrder.ascending ? 0.5 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: Assets.icons.arrowDown.svg(),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 8, bottom: 8),
            child: PlatformTextField(
              fillColor: AppColorLight.foregroundWhite,
              filled: true,
              onChanged: onSearchChanged,
            ),
          ),
        ],
      ),
    ),
  );
}
