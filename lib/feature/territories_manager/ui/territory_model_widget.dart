import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/feature/territories_manager/data/territory_model_actions.dart';

class TerritoryModelWidget extends StatelessWidget {
  static final _dateFormatter = DateFormat('dd.MM.yyyy');

  final TerritoryModel territory;
  final bool isSelected;
  final VoidCallback? onTap;
  final VoidCallback? onMenuTap;

  const TerritoryModelWidget({super.key, required this.territory, this.isSelected = false, this.onTap, this.onMenuTap});

  // TODO: need up localization
  String get _formatDateRange =>
      '${_dateFormatter.format(territory.dateFrom)} to ${_dateFormatter.format(territory.dateTo)}';

  @override
  Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(
      boxShadow: [BoxShadow(color: Color(0x1A020242), offset: Offset(0, 4), blurRadius: 8, spreadRadius: 0)],
    ),
    child: Container(
      decoration: BoxDecoration(
        color: isSelected ? AppColorLight.foregroundWhite : AppColorLight.pxBackground,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: AppColorLight.pxSubtleShadeBorders),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isSelected ? null : onTap,
          borderRadius: BorderRadius.circular(7),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColorLight.foregroundWhite,
                        borderRadius: BorderRadius.circular(3),
                        border: Border.all(color: AppColorLight.pxSubtleShadeBorders),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          territory.isActive
                              ? Assets.icons.play.svg(
                                  width: 14,
                                  height: 14,
                                  colorFilter: const ColorFilter.mode(AppColorLight.gray3, BlendMode.srcIn),
                                )
                              : Assets.icons.pause.svg(
                                  width: 14,
                                  height: 14,
                                  colorFilter: const ColorFilter.mode(AppColorLight.gray3, BlendMode.srcIn),
                                ),
                          const SizedBox(width: 4),
                          Text(
                            territory.isActive
                                ? L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_ACTIVE')
                                : L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_INACTIVE'),
                            style: AppTypography.pxFinePrintBold.copyWith(color: AppColorLight.gray3),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    PopupMenuButton<TerritoryModelActions>(
                      icon: Assets.icons.dotsThreeVertical.svg(
                        width: 24,
                        height: 24,
                        colorFilter: const ColorFilter.mode(AppColorLight.pxAction, BlendMode.srcIn),
                      ),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      offset: const Offset(18, 40),
                      menuPadding: EdgeInsets.zero,
                      clipBehavior: Clip.hardEdge,
                      onSelected: (value) {
                        switch (value) {
                          case TerritoryModelActions.edit:
                            // TODO: open edit territory model
                            break;
                        }
                      },
                      itemBuilder: (BuildContext context) => [
                        PopupMenuItem<TerritoryModelActions>(
                          value: TerritoryModelActions.edit,
                          child: Row(
                            children: [
                              Assets.icons.pencil.svg(
                                width: 24,
                                height: 24,
                                colorFilter: const ColorFilter.mode(AppColorLight.gray1, BlendMode.srcIn),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_EDIT'),
                                style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, thickness: 1, color: AppColorLight.pxSubtleShadeBorders),
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
                child: Text(territory.name, style: AppTypography.pxH2.copyWith(color: AppColorLight.gray1)),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, top: 4, bottom: 16),
                child: Text(_formatDateRange, style: AppTypography.pxFinePrint.copyWith(color: AppColorLight.gray1)),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
