import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/feature/territories_manager/data/territory_model_actions.dart';
import 'package:platform_admin/feature/territory_model_creator/ui/territory_model_creator_screen.dart';

class TerritoryModelWidget extends StatelessWidget {
  static final _dateFormatter = DateFormat('dd.MM.yyyy');
  static const _borderRadius = BorderRadius.all(Radius.circular(7));
  static const _iconSize = 14.0;
  static const _menuIconSize = 24.0;

  const TerritoryModelWidget({super.key, required this.territory, this.isSelected = false, this.onTap, this.onMenuTap});

  final TerritoryModel territory;
  final bool isSelected;
  final VoidCallback? onTap;
  final VoidCallback? onMenuTap;

  @override
  Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(
      boxShadow: [BoxShadow(color: Color(0x1A020242), offset: Offset(0, 4), blurRadius: 8, spreadRadius: 0)],
    ),
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: isSelected ? AppColorLight.foregroundWhite : AppColorLight.pxBackground,
        borderRadius: _borderRadius,
        border: Border.all(color: AppColorLight.pxSubtleShadeBorders),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isSelected ? null : onTap,
          borderRadius: _borderRadius,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Header(
                isActive: territory.isActive,
                onMenuSelected: (action) => _handleMenuAction(action: action, context: context),
              ),
              const Divider(height: 1, thickness: 1, color: AppColorLight.pxSubtleShadeBorders),
              _Content(name: territory.name, dateRange: _formatDateRange),
            ],
          ),
        ),
      ),
    ),
  );

  String get _formatDateRange {
    final from = _dateFormatter.format(territory.dateFrom);
    final to = _dateFormatter.format(territory.dateTo);
    final separator = L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_ALL_TO');
    return '$from $separator $to';
  }

  void _handleMenuAction({required TerritoryModelActions action, required BuildContext context}) {
    switch (action) {
      case TerritoryModelActions.edit:
        TerritoryModelCreatorScreen.show(context: context, territory: territory);
        break;
    }
  }
}

// Header with status badge and menu
class _Header extends StatelessWidget {
  const _Header({required this.isActive, required this.onMenuSelected});

  final bool isActive;
  final ValueChanged<TerritoryModelActions> onMenuSelected;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(8),
    child: Row(
      children: [
        _StatusBadge(isActive: isActive),
        const Spacer(),
        _MenuButton(onSelected: onMenuSelected),
      ],
    ),
  );
}

// Status badge (Active/Inactive)
class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.isActive});

  final bool isActive;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: AppColorLight.foregroundWhite,
      borderRadius: BorderRadius.circular(3),
      border: Border.all(color: AppColorLight.pxSubtleShadeBorders),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _StatusIcon(isActive: isActive),
        const SizedBox(width: 4),
        _StatusText(isActive: isActive),
      ],
    ),
  );
}

// Status icon (play/pause)
class _StatusIcon extends StatelessWidget {
  const _StatusIcon({required this.isActive});

  final bool isActive;

  static const _colorFilter = ColorFilter.mode(AppColorLight.gray3, BlendMode.srcIn);

  @override
  Widget build(BuildContext context) {
    final icon = isActive ? Assets.icons.play : Assets.icons.pause;
    return icon.svg(
      width: TerritoryModelWidget._iconSize,
      height: TerritoryModelWidget._iconSize,
      colorFilter: _colorFilter,
    );
  }
}

// Status text label
class _StatusText extends StatelessWidget {
  const _StatusText({required this.isActive});

  final bool isActive;

  static final _textStyle = AppTypography.pxFinePrintBold.copyWith(color: AppColorLight.gray3);

  @override
  Widget build(BuildContext context) {
    final text = isActive
        ? L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_ACTIVE')
        : L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_INACTIVE');

    return Text(text, style: _textStyle);
  }
}

// Three-dot menu button
class _MenuButton extends StatelessWidget {
  const _MenuButton({required this.onSelected});

  final ValueChanged<TerritoryModelActions> onSelected;

  static const _colorFilter = ColorFilter.mode(AppColorLight.pxAction, BlendMode.srcIn);

  @override
  Widget build(BuildContext context) => PopupMenuButton<TerritoryModelActions>(
    icon: Assets.icons.dotsThreeVertical.svg(
      width: TerritoryModelWidget._menuIconSize,
      height: TerritoryModelWidget._menuIconSize,
      colorFilter: _colorFilter,
    ),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    offset: const Offset(18, 40),
    menuPadding: EdgeInsets.zero,
    clipBehavior: Clip.hardEdge,
    onSelected: onSelected,
    itemBuilder: (_) => const [_EditMenuItem()],
  );
}

// Edit menu item
class _EditMenuItem extends PopupMenuItem<TerritoryModelActions> {
  const _EditMenuItem() : super(value: TerritoryModelActions.edit, child: const _EditMenuItemContent());
}

class _EditMenuItemContent extends StatelessWidget {
  const _EditMenuItemContent();

  static const _colorFilter = ColorFilter.mode(AppColorLight.gray1, BlendMode.srcIn);

  static final _textStyle = AppTypography.pxBody.copyWith(color: AppColorLight.gray1);

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Assets.icons.pencil.svg(
        width: TerritoryModelWidget._menuIconSize,
        height: TerritoryModelWidget._menuIconSize,
        colorFilter: _colorFilter,
      ),
      const SizedBox(width: 12),
      Text(L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_EDIT'), style: _textStyle),
    ],
  );
}

// Content section with name and date range
class _Content extends StatelessWidget {
  const _Content({required this.name, required this.dateRange});

  final String name;
  final String dateRange;

  static final _nameStyle = AppTypography.pxH2.copyWith(color: AppColorLight.gray1);

  static final _dateStyle = AppTypography.pxFinePrint.copyWith(color: AppColorLight.gray1);

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
        child: Text(name, style: _nameStyle),
      ),
      Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 4, bottom: 16),
        child: Text(dateRange, style: _dateStyle),
      ),
    ],
  );
}
