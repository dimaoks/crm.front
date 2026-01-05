import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/ui/platform_filled_button_color_scheme.dart';

class PlatformIconButton extends StatefulWidget {
  const PlatformIconButton({
    super.key,
    required this.svgImage,
    this.onPressed,
    this.svgActiveColor,
    this.colorScheme,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  });

  final SvgGenImage svgImage;
  final VoidCallback? onPressed;
  final Color? svgActiveColor;
  final PlatformFilledButtonColorScheme? colorScheme;
  final EdgeInsets padding;

  @override
  State<PlatformIconButton> createState() => _PlatformIconButtonState();
}

class _PlatformIconButtonState extends State<PlatformIconButton> {
  static const _iconSize = 24.0;

  bool _isHovered = false;
  bool _isPressed = false;

  void _handleTapDown(TapDownDetails details) {
    if (widget.onPressed != null) {
      setState(() => _isPressed = true);
    }
  }

  void _handleTapUp(TapUpDetails details) {
    if (widget.onPressed != null) {
      setState(() => _isPressed = false);
      widget.onPressed!();
    }
  }

  void _handleTapCancel() {
    setState(() => _isPressed = false);
  }

  @override
  Widget build(BuildContext context) {
    final isEnabled = widget.onPressed != null;
    Color? backgroundColor;

    if (!isEnabled) {
      backgroundColor = AppColorLight.pxDisabled;
    } else if (_isPressed) {
      backgroundColor = widget.colorScheme?.pressedColor;
    } else if (_isHovered) {
      backgroundColor = widget.colorScheme?.hoverColor;
    } else {
      backgroundColor = widget.colorScheme?.color;
    }

    return backgroundColor == null
        ? Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: widget.onPressed,
              child: Container(
                padding: widget.padding,
                height: _iconSize + widget.padding.vertical,
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: isEnabled && !_isPressed ? widget.colorScheme?.boxShadow : [],
                ),
                child: Center(
                  child: widget.svgImage.svg(
                    width: _iconSize,
                    height: _iconSize,
                    colorFilter: widget.onPressed == null
                        ? const ColorFilter.mode(AppColorLight.pxDisabled, BlendMode.srcIn)
                        : ColorFilter.mode(widget.svgActiveColor ?? AppColorLight.pxAction, BlendMode.srcIn),
                  ),
                ),
              ),
            ),
          )
        : MouseRegion(
            onEnter: (_) {
              if (isEnabled) {
                setState(() => _isHovered = true);
              }
            },
            onExit: (_) {
              setState(() {
                _isHovered = false;
                _isPressed = false;
              });
            },
            cursor: isEnabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
            child: GestureDetector(
              onTapDown: _handleTapDown,
              onTapUp: _handleTapUp,
              onTapCancel: _handleTapCancel,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 100),
                curve: Curves.easeInOut,
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: isEnabled && !_isPressed ? widget.colorScheme?.boxShadow : [],
                ),
                padding: widget.padding,
                height: _iconSize + widget.padding.vertical,
                child: widget.svgImage.svg(
                  width: _iconSize,
                  height: _iconSize,
                  colorFilter: widget.onPressed == null
                      ? const ColorFilter.mode(AppColorLight.pxDisabled, BlendMode.srcIn)
                      : ColorFilter.mode(widget.svgActiveColor ?? AppColorLight.pxAction, BlendMode.srcIn),
                ),
              ),
            ),
          );
  }
}
