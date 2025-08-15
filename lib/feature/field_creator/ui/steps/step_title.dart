import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

class StepTitle extends StatelessWidget {
  const StepTitle({
    super.key,
    required this.title,
    required this.stepNumber,
    required this.disabled,
    required this.filled,
    this.onEdit,
    this.child = const SizedBox.shrink(),
  });

  final String title;
  final String stepNumber;

  final bool disabled;
  final bool filled;

  final VoidCallback? onEdit;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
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
                  margin: EdgeInsets.all(2),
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
                        ? Icon(Icons.check, color: AppColorLight.foregroundWhite, size: 14)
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
              child: filled && onEdit != null
                  ? Row(
                      children: [
                        Expanded(child: child),
                        GestureDetector(
                          onTap: onEdit,
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: Assets.icons.pencil.svg(width: 18, height: 18),
                          ),
                        ),
                      ],
                    )
                  : SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }
}
