import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

class BoolTableHeader extends StatefulWidget {
  const BoolTableHeader({
    super.key,
    required this.title,
    required this.width,
    this.value,
    this.onFilterChanged,
    this.onChanged,
  });

  final String title;
  final double width;
  final bool? value;
  final ValueChanged<bool>? onChanged;
  final ValueChanged<bool?>? onFilterChanged;

  @override
  State<BoolTableHeader> createState() => _BoolTableHeaderState();
}

class _BoolTableHeaderState extends State<BoolTableHeader> {
  @override
  Widget build(BuildContext context) => SizedBox(
    width: widget.width,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16).copyWith(bottom: 8, top: 4),
          child: Row(
            spacing: 6,
            children: [
              Checkbox(
                value: widget.value,
                onChanged: widget.onChanged == null
                    ? null
                    : (value) {
                        widget.onChanged?.call(value ?? false);
                      },
                tristate: true,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: VisualDensity.compact,
                fillColor: WidgetStateProperty.resolveWith((states) {
                  if (widget.value == null || widget.onChanged == null) {
                    return AppColorLight.disabled;
                  } else if (states.contains(WidgetState.selected)) {
                    return AppColorLight.pxAction;
                  }

                  return AppColorLight.pxBackground;
                }),
                side: const BorderSide(color: AppColorLight.gray3),
                checkColor: AppColorLight.foregroundWhite,
              ),
              Flexible(
                child: Text(widget.title, style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray2)),
              ),
            ],
          ),
        ),
        PlatformBoolHeaderPopup(onSelected: widget.onFilterChanged),
      ],
    ),
  );
}

class PlatformBoolHeaderPopup extends StatefulWidget {
  const PlatformBoolHeaderPopup({super.key, this.onSelected});

  final ValueChanged<bool?>? onSelected;

  @override
  State<PlatformBoolHeaderPopup> createState() => _PlatformBoolHeaderPopupState();
}

class _PlatformBoolHeaderPopupState extends State<PlatformBoolHeaderPopup> {
  final _layerLink = LayerLink();

  OverlayEntry? _overlayEntry;
  OverlayEntry? _backdropEntry;

  bool _hovered = false;
  bool? _selected;

  void _removePopup() {
    _overlayEntry?.remove();
    _overlayEntry?.dispose();
    _overlayEntry = null;

    _backdropEntry?.remove();
    _backdropEntry?.dispose();
    _backdropEntry = null;
  }

  void _showPopup() {
    if (_overlayEntry != null || _backdropEntry != null) {
      _removePopup();
      return;
    }

    final RenderBox renderBox = context.findRenderObject() as RenderBox;

    _overlayEntry = OverlayEntry(
      builder: (context) => _PopupPosition(
        layerLink: _layerLink,
        removePopup: _removePopup,
        parentOffset: renderBox.localToGlobal(Offset.zero),
        onSelected: (value) {
          setState(() {
            _selected = value;
          });
          widget.onSelected?.call(value);
          _removePopup();
        },
      ),
    );

    _backdropEntry = OverlayEntry(
      builder: (context) => Positioned.fill(
        child: GestureDetector(
          onTap: _removePopup,
          behavior: HitTestBehavior.translucent,
          child: Container(color: Colors.transparent),
        ),
      ),
    );

    Overlay.of(context).insert(_backdropEntry!);
    Overlay.of(context).insert(_overlayEntry!);
  }

  @override
  Widget build(BuildContext context) => CompositedTransformTarget(
    link: _layerLink,
    child: InkWell(
      onTap: _showPopup,
      onHover: (value) => setState(() => _hovered = value),
      child: Container(
        height: 32,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: _hovered ? AppColorLight.gray6 : AppColorLight.foregroundWhite,
          border: Border.all(color: AppColorLight.gray5),
          borderRadius: BorderRadius.circular(4),
        ),
        margin: const EdgeInsets.only(left: 8, right: 8, bottom: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          spacing: 6,
          children: [
            Expanded(
              child: Text(switch (_selected) {
                null => L10n.of('ADMIN_TOOL.PLATFORM.BOTH'),
                true => L10n.of('ADMIN_TOOL.PLATFORM.TRUE'),
                false => L10n.of('ADMIN_TOOL.PLATFORM.FALSE'),
              }, style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray2)),
            ),
            Assets.icons.filter.svg(),
          ],
        ),
      ),
    ),
  );
}

class _PopupPosition extends StatefulWidget {
  const _PopupPosition({
    required this.layerLink,
    required this.removePopup,
    required this.onSelected,
    required this.parentOffset,
  });

  final LayerLink layerLink;
  final VoidCallback removePopup;
  final ValueChanged<bool?> onSelected;
  final Offset parentOffset;

  @override
  State<_PopupPosition> createState() => _PopupPositionState();
}

class _PopupPositionState extends State<_PopupPosition> {
  final double _popupWidth = 140;

  @override
  Widget build(BuildContext context) {
    const dropdownMaxHeight = 100;
    final isUp = (dropdownMaxHeight + widget.parentOffset.dy) > MediaQuery.sizeOf(context).height;

    return AnimatedPositioned(
      duration: Durations.short2,
      width: _popupWidth,
      child: CompositedTransformFollower(
        link: widget.layerLink,
        showWhenUnlinked: false,
        targetAnchor: isUp ? Alignment.topCenter : Alignment.bottomCenter,
        followerAnchor: isUp ? Alignment.bottomCenter : Alignment.topCenter,
        offset: Offset(0, isUp ? 8 : -8),
        child: _PopupMenu(removePopup: widget.removePopup, onSelected: widget.onSelected),
      ),
    );
  }
}

class _PopupMenu extends StatefulWidget {
  const _PopupMenu({required this.removePopup, required this.onSelected});

  final VoidCallback removePopup;
  final ValueChanged<bool?> onSelected;

  @override
  State<_PopupMenu> createState() => __PopupMenuState();
}

class __PopupMenuState extends State<_PopupMenu> {
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: AppColorLight.foregroundWhite,
      borderRadius: BorderRadius.circular(6),
      border: Border.all(color: AppColorLight.gray5, strokeAlign: BorderSide.strokeAlignOutside),
      boxShadow: const [BoxShadow(color: Color(0x1A000000), blurRadius: 12, offset: Offset(0, 2))],
    ),
    clipBehavior: Clip.antiAlias,
    child: Column(
      children: [
        _Item(onPressed: () => widget.onSelected(null), title: L10n.of('ADMIN_TOOL.PLATFORM.BOTH')),
        _Item(onPressed: () => widget.onSelected(true), title: L10n.of('ADMIN_TOOL.PLATFORM.TRUE')),
        _Item(onPressed: () => widget.onSelected(false), title: L10n.of('ADMIN_TOOL.PLATFORM.FALSE')),
      ],
    ),
  );
}

class _Item extends StatelessWidget {
  const _Item({required this.title, this.onPressed});

  final String title;

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColorLight.foregroundWhite,
    child: InkWell(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: Row(
          spacing: 10,
          children: [Text(title, style: AppTypography.pxBody.copyWith(color: AppColorLight.gray2))],
        ),
      ),
    ),
  );
}
