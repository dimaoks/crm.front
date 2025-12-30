import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/domain/model/sort_field.dart';
import 'package:platform_admin/domain/model/sort_order.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_bloc.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_event.dart';

class TerritoriesHeaderWidget extends StatelessWidget {
  const TerritoriesHeaderWidget({
    super.key,
    required this.apiNameWidth,
    required this.actionsWidth,
    required this.sortOrder,
    required this.sortField,
  });

  static const _headerHeight = 50.0;
  static const _animationDuration = Duration(milliseconds: 200);

  final double apiNameWidth;
  final double actionsWidth;
  final SortOrder sortOrder;
  final SortField sortField;

  @override
  Widget build(BuildContext context) => Container(
    height: _headerHeight,
    color: AppColorLight.pxHoverAccent,
    child: Row(
      children: [
        const SizedBox(width: 16),
        Expanded(
          child: _SortableColumn(
            label: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_TERRITORY'),
            isActive: sortField == SortField.territory,
            sortOrder: sortOrder,
            onTap: () => _handleSortTap(context),
          ),
        ),
        const _Divider(),
        _FixedColumn(width: apiNameWidth, label: L10n.of('ADMIN_TOOL.PLATFORM.API_NAME')),
        const _Divider(),
        _FixedColumn(width: actionsWidth, label: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_ACTIONS')),
      ],
    ),
  );

  void _handleSortTap(BuildContext context) {
    context.read<TerritoriesManagerBloc>().add(UpdateSortOrderEvent(value: sortOrder.toggle()));
  }
}

// Sortable column with arrow indicator
class _SortableColumn extends StatelessWidget {
  const _SortableColumn({required this.label, required this.isActive, required this.sortOrder, required this.onTap});

  final String label;
  final bool isActive;
  final SortOrder sortOrder;
  final VoidCallback onTap;

  static final _textStyle = AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1);

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Row(
      children: [
        Flexible(
          child: Text(label, style: _textStyle, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
        if (isActive) ...[const SizedBox(width: 8), _SortIndicator(sortOrder: sortOrder)],
      ],
    ),
  );
}

// Animated sort direction indicator
class _SortIndicator extends StatelessWidget {
  const _SortIndicator({required this.sortOrder});

  final SortOrder sortOrder;

  @override
  Widget build(BuildContext context) => AnimatedRotation(
    turns: sortOrder == SortOrder.ascending ? 0.5 : 0,
    duration: TerritoriesHeaderWidget._animationDuration,
    child: Assets.icons.arrowDown.svg(),
  );
}

// Fixed-width column without sorting
class _FixedColumn extends StatelessWidget {
  const _FixedColumn({required this.width, required this.label});

  final double width;
  final String label;

  static final _textStyle = AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1);

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: Text(label, style: _textStyle, maxLines: 1, overflow: TextOverflow.ellipsis),
  );
}

// Vertical divider between columns
class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) =>
      Container(height: 18, width: 2, color: AppColorLight.gray5, margin: const EdgeInsets.symmetric(horizontal: 16));
}
