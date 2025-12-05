import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_divider.dart';

class PlatformDropdownField<T> extends StatefulWidget {
  const PlatformDropdownField({
    super.key,
    required this.label,
    required this.items,
    required this.itemBuilder,
    required this.labelBuilder,
    this.headerBuilder,
    this.hintText,
    this.onChanged,
    this.value,
    this.dropdownWidth,
    this.dropdownMaxHeight,
    this.required = false,
    this.enabled = true,
    this.readOnly = false,
    this.errorText,
  });

  final String label;

  final List<T> items;

  final Widget Function(BuildContext context, VoidCallback close)? headerBuilder;

  final Widget Function(T item) itemBuilder;

  final String? Function(T? item) labelBuilder;

  final String? hintText;

  final ValueChanged<T?>? onChanged;

  final T? value;

  final double? dropdownWidth;

  final double? dropdownMaxHeight;

  final bool required;

  final bool enabled;

  final String? errorText;

  final bool readOnly;

  @override
  State<PlatformDropdownField<T>> createState() => _PlatformDropdownFieldState<T>();
}

class _PlatformDropdownFieldState<T> extends State<PlatformDropdownField<T>> {
  final LayerLink _layerLink = LayerLink();

  final TextEditingController _controller = TextEditingController();
  OverlayEntry? _overlayEntry;
  OverlayEntry? _outsideOverlayEntry;
  bool _isOpen = false;

  late final _itemsNotifier = ValueNotifier<List<T>>(widget.items);
  late var _value = widget.labelBuilder(widget.value);

  @override
  void initState() {
    super.initState();
    _updateControllerText();
  }

  @override
  void didUpdateWidget(covariant PlatformDropdownField<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _updateControllerText();
    }

    if (!const DeepCollectionEquality().equals(oldWidget.items, widget.items)) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (mounted) _itemsNotifier.value = widget.items;
      });
    }
  }

  void _updateControllerText() {
    _value = widget.labelBuilder(widget.value);
  }

  OverlayEntry _createOutsideOverlayEntry() => OverlayEntry(
    builder: (context) => Positioned.fill(
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => _hideOverlay(),
        onHorizontalDragStart: (_) => _hideOverlay(),
      ),
    ),
  );

  void _showOverlay() {
    if (_overlayEntry != null) return;

    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final Size size = renderBox.size;

    final dropdownMaxHeight = widget.dropdownMaxHeight ?? 200;
    final isUp = (dropdownMaxHeight + renderBox.localToGlobal(Offset.zero).dy) > MediaQuery.sizeOf(context).height;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        width: widget.dropdownWidth ?? size.width,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          targetAnchor: isUp ? Alignment.topCenter : Alignment.bottomCenter,
          followerAnchor: isUp ? Alignment.bottomCenter : Alignment.topCenter,
          offset: Offset(0, isUp ? 4 : -4),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: dropdownMaxHeight, minHeight: 50),
            child: Material(
              color: AppColorLight.foregroundWhite,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: AppColorLight.foregroundWhite,
                  border: Border.all(color: AppColorLight.foregroundWhite),
                  boxShadow: const [BoxShadow(offset: Offset(0, 4), blurRadius: 48, color: Color(0x1A21212A))],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    widget.headerBuilder?.call(context, _hideOverlay) ?? const SizedBox.shrink(),
                    Flexible(
                      child: ValueListenableBuilder<List<T>>(
                        valueListenable: _itemsNotifier,
                        builder: (context, items, _) => ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          shrinkWrap: true,
                          itemCount: items.length,
                          separatorBuilder: (context, index) => const PlatformDivider(height: 1),
                          itemBuilder: (context, index) {
                            final item = items[index];
                            return GestureDetector(
                              onTap: () {
                                _selectItem(item);
                                _hideOverlay();
                              },
                              child: widget.itemBuilder(item),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_outsideOverlayEntry ??= _createOutsideOverlayEntry());
    Overlay.of(context).insert(_overlayEntry!);
    setState(() => _isOpen = true);
  }

  void _hideOverlay() {
    _overlayEntry?.remove();
    _outsideOverlayEntry?.remove();
    _overlayEntry = null;
    _outsideOverlayEntry = null;
    _isOpen = false;
  }

  void _selectItem(T item) {
    if (widget.onChanged != null) {
      widget.onChanged!(item);
    }

    _value = widget.labelBuilder(item);
  }

  @override
  Widget build(BuildContext context) {
    final hasError = widget.errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Text.rich(
            TextSpan(
              text: widget.label,
              style: AppTypography.pxBodyMedium.copyWith(color: hasError ? AppColorLight.pxAlert : AppColorLight.gray2),
              children: [
                if (widget.required)
                  WidgetSpan(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 2),
                      child: Assets.icons.required.svg(width: 12, height: 12),
                    ),
                    alignment: PlaceholderAlignment.top,
                  ),
              ],
            ),
          ),
        ),
        CompositedTransformTarget(
          link: _layerLink,
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: widget.enabled && !widget.readOnly
                ? () {
                    if (_isOpen) {
                      _hideOverlay();
                    } else {
                      _showOverlay();
                    }
                  }
                : null,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: hasError ? AppColorLight.pxAlert : AppColorLight.gray5),
                color: widget.readOnly ? AppColorLight.pxShadedBackground : AppColorLight.foregroundWhite,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),

              child: Row(
                spacing: 8,
                children: [
                  Expanded(child: Text(_value ?? widget.hintText ?? '')),
                  Assets.icons.caretUpDown.svg(width: 18, height: 18),
                ],
              ),
            ),
          ),
        ),
        if (widget.errorText?.isNotEmpty ?? false)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: 12),
            child: Text(widget.errorText ?? '', style: AppTypography.pxBody.copyWith(color: AppColorLight.pxAlert)),
          ),
      ],
    );
  }

  @override
  void dispose() {
    _hideOverlay();
    _controller.dispose();
    _itemsNotifier.dispose();
    super.dispose();
  }
}
