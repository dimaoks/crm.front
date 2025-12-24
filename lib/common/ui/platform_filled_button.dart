import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

enum PlatformFilledButtonColorScheme {
  blue,
  black,
  red;

  Color get color => switch (this) {
    PlatformFilledButtonColorScheme.blue => AppColorLight.pxAction,
    PlatformFilledButtonColorScheme.black => Colors.black,
    PlatformFilledButtonColorScheme.red => AppColorLight.pxAlert,
  };

  Color get hoverColor => switch (this) {
    PlatformFilledButtonColorScheme.blue => const Color(0xFF0052CC),
    PlatformFilledButtonColorScheme.black => const Color(0xFF1A1A1A),
    PlatformFilledButtonColorScheme.red => const Color(0xFFD00606),
  };

  Color get pressedColor => switch (this) {
    PlatformFilledButtonColorScheme.blue => const Color(0xFF0043A6),
    PlatformFilledButtonColorScheme.black => const Color(0xFF0D0D0D),
    PlatformFilledButtonColorScheme.red => const Color(0xFFA80505),
  };

  List<BoxShadow> get boxShadow => switch (this) {
    PlatformFilledButtonColorScheme.blue => [
      const BoxShadow(offset: Offset(0, 1), blurRadius: 2, spreadRadius: 0, color: Color(0x40000000)),
      const BoxShadow(offset: Offset(0, 2), blurRadius: 4, spreadRadius: 0, color: Color(0x20000000)),
    ],
    PlatformFilledButtonColorScheme.black => [
      const BoxShadow(offset: Offset(0, 1), blurRadius: 2, spreadRadius: 0, color: Color(0x40000000)),
      const BoxShadow(offset: Offset(0, 2), blurRadius: 4, spreadRadius: 0, color: Color(0x20000000)),
    ],
    PlatformFilledButtonColorScheme.red => [
      const BoxShadow(offset: Offset(0, 1), blurRadius: 2, spreadRadius: 0, color: Color(0x40000000)),
      const BoxShadow(offset: Offset(0, 2), blurRadius: 4, spreadRadius: 0, color: Color(0x20000000)),
    ],
  };
}

class PlatformFilledButton extends StatefulWidget {
  const PlatformFilledButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.colorScheme = PlatformFilledButtonColorScheme.blue,
  });

  final String label;
  final SvgGenImage? icon;
  final VoidCallback? onPressed;
  final PlatformFilledButtonColorScheme colorScheme;

  @override
  State<PlatformFilledButton> createState() => _PlatformFilledButtonState();
}

class _PlatformFilledButtonState extends State<PlatformFilledButton> {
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

    Color backgroundColor;
    if (!isEnabled) {
      backgroundColor = AppColorLight.pxDisabled;
    } else if (_isPressed) {
      backgroundColor = widget.colorScheme.pressedColor;
    } else if (_isHovered) {
      backgroundColor = widget.colorScheme.hoverColor;
    } else {
      backgroundColor = widget.colorScheme.color;
    }

    return MouseRegion(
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
          constraints: const BoxConstraints(minWidth: 52, minHeight: 36),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(8),
            boxShadow: isEnabled && !_isPressed ? widget.colorScheme.boxShadow : [],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            spacing: 4,
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null) ...[
                widget.icon!.svg(
                  width: 18,
                  height: 18,
                  colorFilter: const ColorFilter.mode(AppColorLight.foregroundWhite, BlendMode.srcIn),
                ),
              ],
              Flexible(
                child: Text(
                  widget.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.pxBodyMedium.copyWith(
                    color: AppColorLight.foregroundWhite,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
