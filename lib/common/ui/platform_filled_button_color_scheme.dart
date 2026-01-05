import 'package:flutter/material.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';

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
