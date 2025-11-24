import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/feature/object/bloc/object_bloc.dart';
import 'package:platform_admin/feature/object/bloc/object_event.dart';
import 'package:platform_admin/feature/object/data/object_menu_item.dart';

class LeftColumn extends StatelessWidget {
  const LeftColumn({super.key, required this.object, required this.selectedMenuItem, required this.allowedMenuItems});

  final Set<ObjectMenuItem> allowedMenuItems;
  final ObjectMetadata object;
  final ObjectMenuItem selectedMenuItem;

  VoidCallback? _onMenuItemPressed(ObjectMenuItem menuItem, BuildContext context) {
    if (!allowedMenuItems.contains(menuItem)) return null;

    return () => context.read<ObjectBloc>().add(ObjectEvent.selectMenuItem(menuItem: menuItem));
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Align(
        alignment: Alignment.centerLeft,
        child: InkWell(
          onTap: () => context.pop(),
          child: Padding(
            padding: const EdgeInsets.only(left: 12, top: 4, bottom: 4),
            child: Row(
              spacing: 4,
              mainAxisSize: MainAxisSize.min,
              children: [
                Assets.icons.arrowLeft.svg(width: 24, height: 24),
                Text(
                  L10n.of('ADMIN_TOOL.PLATFORM.FULL_OBJECTS_LIST'),
                  style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.pxAction),
                ),
              ],
            ),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(left: 12, top: 8, bottom: 8),
        child: Text(object.label, style: AppTypography.pxH1.copyWith(color: AppColorLight.gray2)),
      ),
      Column(
        spacing: 4,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _MenuGroupItem(
            selected: selectedMenuItem == ObjectMenuItem.field,
            icon: Assets.icons.fields,
            label: L10n.of('ADMIN_TOOL.PLATFORM.FIELDS'),
            onPressed: _onMenuItemPressed(ObjectMenuItem.field, context),
          ),
          _MenuGroupItem(
            selected: selectedMenuItem == ObjectMenuItem.settings,
            icon: Assets.icons.gear,
            label: L10n.of('ADMIN_TOOL.PLATFORM.SETTINGS'),
            onPressed: _onMenuItemPressed(ObjectMenuItem.settings, context),
          ),
          _MenuGroupItem(
            selected: false,
            icon: Assets.icons.shieldStar,
            label: L10n.of('ADMIN_TOOL.PLATFORM.SECURITY'),
            subItems: [
              _MenuItem(
                selected: selectedMenuItem == ObjectMenuItem.ols,
                label: L10n.of('ADMIN_TOOL.PLATFORM.OLS'),
                onPressed: _onMenuItemPressed(ObjectMenuItem.ols, context),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

class _MenuGroupItem extends StatefulWidget {
  const _MenuGroupItem({
    required this.selected,
    required this.label,
    required this.icon,
    this.onPressed,
    this.subItems = const [],
  });

  final bool selected;
  final String label;
  final SvgGenImage icon;
  final VoidCallback? onPressed;

  final List<_MenuItem> subItems;

  @override
  State<_MenuGroupItem> createState() => _MenuGroupItemState();
}

class _MenuGroupItemState extends State<_MenuGroupItem> {
  bool _isHovering = false;
  late bool _isDisabled = widget.onPressed == null && widget.subItems.every((item) => item.onPressed == null);

  @override
  void didUpdateWidget(covariant _MenuGroupItem oldWidget) {
    _isDisabled = widget.onPressed == null && widget.subItems.every((item) => item.onPressed == null);
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) => Column(
    spacing: 4,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      InkWell(
        onTap: widget.onPressed,
        onHover: (value) => setState(() => _isHovering = value),
        child: AnimatedContainer(
          duration: Durations.short1,
          decoration: widget.selected
              ? BoxDecoration(
                  color: AppColorLight.foregroundWhite,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: AppColorLight.pxSubtleShadeBorders,
                    width: 1,
                    strokeAlign: BorderSide.strokeAlignOutside,
                  ),
                  boxShadow: const [BoxShadow(color: Color(0x1A536BFF), blurRadius: 1, offset: Offset(0, 1))],
                )
              : _isHovering
              ? BoxDecoration(
                  color: AppColorLight.pxHoverAccent,
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: const [BoxShadow(color: Color(0x1A536BFF), blurRadius: 1, offset: Offset(0, 1))],
                )
              : const BoxDecoration(color: Color(0xFFEFF3F6)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            spacing: 8,
            children: [
              widget.icon.svg(
                width: 24,
                height: 24,
                colorFilter: ColorFilter.mode(_isDisabled ? AppColorLight.gray3 : AppColorLight.gray1, BlendMode.srcIn),
              ),
              Expanded(
                child: Text(
                  widget.label,
                  style: AppTypography.pxBody.copyWith(color: _isDisabled ? AppColorLight.gray3 : AppColorLight.gray1),
                ),
              ),
            ],
          ),
        ),
      ),
      if (widget.subItems.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Column(spacing: 4, crossAxisAlignment: CrossAxisAlignment.stretch, children: widget.subItems),
        ),
    ],
  );
}

class _MenuItem extends StatefulWidget {
  const _MenuItem({required this.selected, required this.label, required this.onPressed});

  final bool selected;
  final String label;
  final VoidCallback? onPressed;

  @override
  State<_MenuItem> createState() => _MenuItemState();
}

class _MenuItemState extends State<_MenuItem> {
  bool _isHovering = false;
  late bool _isDisabled = widget.onPressed == null;

  @override
  void didUpdateWidget(covariant _MenuItem oldWidget) {
    _isDisabled = widget.onPressed == null;
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: widget.onPressed,
    onHover: (value) => setState(() => _isHovering = value),
    child: AnimatedContainer(
      duration: Durations.short1,
      decoration: widget.selected
          ? BoxDecoration(
              color: AppColorLight.foregroundWhite,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: AppColorLight.pxSubtleShadeBorders,
                width: 1,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
              boxShadow: const [BoxShadow(color: Color(0x1A536BFF), blurRadius: 1, offset: Offset(0, 1))],
            )
          : _isHovering
          ? BoxDecoration(
              color: AppColorLight.pxHoverAccent,
              borderRadius: BorderRadius.circular(4),
              boxShadow: const [BoxShadow(color: Color(0x1A536BFF), blurRadius: 1, offset: Offset(0, 1))],
            )
          : const BoxDecoration(color: Color(0xFFEFF3F6)),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        widget.label,
        style: AppTypography.pxBody.copyWith(color: _isDisabled ? AppColorLight.gray3 : AppColorLight.gray1),
      ),
    ),
  );
}
