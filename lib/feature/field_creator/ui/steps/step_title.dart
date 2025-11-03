import 'package:flutter/material.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

class StepTitle extends StatelessWidget {
  const StepTitle({
    super.key,
    required this.title,
    required this.stepNumber,
    required this.disabled,
    required this.filled,
    this.showAction = false,
    this.action,
    // this.child = const SizedBox.shrink(),
  });

  final String title;
  final String stepNumber;

  final bool disabled;
  final bool filled;

  final bool showAction;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 8),
    child: Row(
      children: [
        Expanded(
          child: Row(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: Durations.short4,
                margin: const EdgeInsets.all(2),
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: filled
                      ? AppColorLight.pxAccent
                      : disabled
                      ? AppColorLight.disabled
                      : AppColorLight.gray2,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: filled
                      ? const Icon(Icons.check, color: AppColorLight.foregroundWhite, size: 14)
                      : Text(
                          stepNumber,
                          style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.foregroundWhite),
                        ),
                ),
              ),
              Text(title, style: AppTypography.pxH2),
            ],
          ),
        ),
        Expanded(
          child: AnimatedSwitcher(
            duration: Durations.short4,
            child: showAction && action != null ? action : const SizedBox.shrink(),
          ),
        ),
      ],
    ),
  );
}
