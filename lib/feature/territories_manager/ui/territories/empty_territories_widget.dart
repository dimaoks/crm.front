import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_filled_button.dart';

class EmptyTerritoriesWidget extends StatelessWidget {
  const EmptyTerritoriesWidget({super.key, required this.onButtonPressed});

  static const _contentWidth = 200.0;
  static const _iconContainerSize = 96.0;
  static const _iconSize = 39.0;

  final VoidCallback onButtonPressed;

  @override
  Widget build(BuildContext context) => Center(
    child: SizedBox(
      width: _contentWidth,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _IconContainer(),
          const SizedBox(height: 24),
          _TitleText(),
          const SizedBox(height: 16),
          _HintText(),
          const SizedBox(height: 8),
          _ActionButton(onPressed: onButtonPressed),
        ],
      ),
    ),
  );
}

// Circular icon container
class _IconContainer extends StatelessWidget {
  const _IconContainer();

  @override
  Widget build(BuildContext context) => Center(
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: AppColorLight.foregroundWhite,
        borderRadius: BorderRadius.circular(EmptyTerritoriesWidget._iconContainerSize),
      ),
      child: const SizedBox(
        width: EmptyTerritoriesWidget._iconContainerSize,
        height: EmptyTerritoriesWidget._iconContainerSize,
        child: Center(child: _Icon()),
      ),
    ),
  );
}

// Map icon
class _Icon extends StatelessWidget {
  const _Icon();

  static const _colorFilter = ColorFilter.mode(AppColorLight.pxAction, BlendMode.srcIn);

  @override
  Widget build(BuildContext context) =>
      Assets.icons.mapTrifold.svg(width: EmptyTerritoriesWidget._iconSize, colorFilter: _colorFilter);
}

// "No territories" title
class _TitleText extends StatelessWidget {
  static final _style = AppTypography.pxH2.copyWith(color: AppColorLight.gray1);

  @override
  Widget build(BuildContext context) =>
      Text(L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_NO_TERRITORIES'), style: _style, textAlign: TextAlign.start);
}

// Hint text
class _HintText extends StatelessWidget {
  static final _style = AppTypography.pxBody.copyWith(color: AppColorLight.gray1);

  @override
  Widget build(BuildContext context) => Text(
    L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_NO_TERRITORIES_HINT'),
    style: _style,
    textAlign: TextAlign.start,
  );
}

// Add territory button
class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      PlatformFilledButton(
        label: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_ADD_TERRITORY'),
        icon: Assets.icons.plus,
        onPressed: onPressed,
      ),
    ],
  );
}
