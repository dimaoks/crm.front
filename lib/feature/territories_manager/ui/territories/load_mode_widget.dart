import 'package:flutter/material.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_state.dart';

class LoadModeWidget extends StatelessWidget {
  const LoadModeWidget({super.key, required this.state, required this.showDivider, required this.onTap});

  final LoadingState state;
  final bool showDivider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      if (showDivider) ...[const Divider(height: 1, color: AppColorLight.gray5)],
      Material(
        color: AppColorLight.foregroundWhite,
        child: InkWell(
          onTap: state == LoadingState.idle ? () => onTap() : null,
          child: Container(
            alignment: Alignment.center,
            height: 48,
            child: Text(
              state == LoadingState.idle
                  ? L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_LOAD_MORE')
                  : state == LoadingState.loadingFirstPage || state == LoadingState.loadingNextPage
                  ? L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_LOADING')
                  : L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_ALL_LOADED'),
              style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.pxAction),
            ),
          ),
        ),
      ),
    ],
  );
}
