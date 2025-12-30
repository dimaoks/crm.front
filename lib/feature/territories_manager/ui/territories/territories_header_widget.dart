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

  final double apiNameWidth;
  final double actionsWidth;
  final SortOrder sortOrder;
  final SortField sortField;

  @override
  Widget build(BuildContext context) => Container(
    height: 50,
    color: AppColorLight.pxHoverAccent,
    child: Row(
      children: [
        const SizedBox(width: 16),
        Expanded(
          flex: 1,
          child: InkWell(
            child: Row(
              children: [
                Text(
                  L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_TERRITORY'),
                  style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (sortField == SortField.territory) ...[
                  const SizedBox(width: 8),
                  AnimatedRotation(
                    turns: sortOrder == SortOrder.ascending ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Assets.icons.arrowDown.svg(),
                  ),
                ],
              ],
            ),
            onTap: () {
              context.read<TerritoriesManagerBloc>().add(UpdateSortOrderEvent(value: sortOrder.toggle()));
            },
          ),
        ),
        Container(height: 18, width: 2, color: AppColorLight.gray5, margin: const EdgeInsets.only(left: 16, right: 16)),
        Expanded(
          flex: 0,
          child: SizedBox(
            width: apiNameWidth,
            child: Text(
              L10n.of('ADMIN_TOOL.PLATFORM.API_NAME'),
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
              L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_ACTIONS'),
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
