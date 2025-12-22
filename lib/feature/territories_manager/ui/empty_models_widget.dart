import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_filled_button.dart';

class EmptyModelsWidget extends StatelessWidget {
  final VoidCallback onButtonPressed;

  const EmptyModelsWidget({super.key, required this.onButtonPressed});

  @override
  Widget build(BuildContext context) => Center(
    child: SizedBox(
      width: 200,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(color: AppColorLight.foregroundWhite, borderRadius: BorderRadius.circular(96)),
              child: Center(
                child: Assets.icons.browsers.svg(
                  width: 39,
                  colorFilter: const ColorFilter.mode(AppColorLight.pxAction, BlendMode.srcIn),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No models',
            style: AppTypography.pxH2.copyWith(color: AppColorLight.gray1),
            textAlign: TextAlign.start,
          ),
          const SizedBox(height: 16),
          Text(
            'In order to add territories, you need to select a model first. Please start with creating one.',
            style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
            textAlign: TextAlign.start,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              PlatformFilledButton(
                label: 'Create a new model',
                icon: Assets.icons.plus,
                onPressed: () => onButtonPressed(),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
