import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

class PlatformSwitch extends StatelessWidget {
  const PlatformSwitch({super.key, this.label, required this.value, required this.onChanged, required this.hint});

  final String? label;
  final bool value;
  final ValueChanged<bool?>? onChanged;
  final String hint;

  @override
  Widget build(BuildContext context) => Column(
    // crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisSize: MainAxisSize.min,
    spacing: 6,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (label != null)
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Text(
            label ?? '',
            style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray2),
            textAlign: TextAlign.start,
          ),
        ),
      Row(
        spacing: 16,
        children: [
          SizedBox(
            height: 32,
            child: FittedBox(
              child: Switch(
                value: value,
                onChanged: onChanged,
                thumbColor: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.disabled)) return AppColorLight.pxDisabled;
                  if (states.contains(WidgetState.selected)) return AppColorLight.pxAction;

                  return AppColorLight.gray2;
                }),
                trackColor: WidgetStateColor.resolveWith((states) {
                  if (states.contains(WidgetState.disabled)) return Colors.white;
                  if (states.contains(WidgetState.selected)) return const Color(0x33006DFF);

                  return AppColorLight.pxShadedBackground;
                }),
                trackOutlineWidth: WidgetStateProperty.all(1),
                trackOutlineColor: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.disabled)) return AppColorLight.pxDisabled;
                  if (states.contains(WidgetState.selected)) return const Color(0x66006DFF);

                  return const Color(0x66828282);
                }),
              ),
            ),
          ),
          Text(
            hint,
            style: GoogleFonts.ibmPlexSans(color: AppColorLight.gray3, fontSize: 12, fontWeight: FontWeight.w400),
          ),
        ],
      ),
    ],
  );
}
