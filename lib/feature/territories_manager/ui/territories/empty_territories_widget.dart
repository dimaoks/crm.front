import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_filled_button.dart';

class EmptyTerritoriesWidget extends StatelessWidget {
  final VoidCallback onButtonPressed;

  const EmptyTerritoriesWidget({super.key, required this.onButtonPressed});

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
                child: Assets.icons.mapTrifold.svg(
                  width: 39,
                  colorFilter: const ColorFilter.mode(AppColorLight.pxAction, BlendMode.srcIn),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_NO_TERRITORIES'),
            style: AppTypography.pxH2.copyWith(color: AppColorLight.gray1),
            textAlign: TextAlign.start,
          ),
          const SizedBox(height: 16),
          Text(
            L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_NO_TERRITORIES_HINT'),
            style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
            textAlign: TextAlign.start,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              PlatformFilledButton(
                label: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_ADD_TERRITORY'),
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
