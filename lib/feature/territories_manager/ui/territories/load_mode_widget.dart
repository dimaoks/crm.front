import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_progress_indicator.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_state.dart';

class LoadModeWidget extends StatelessWidget {
  const LoadModeWidget({
    super.key,
    required this.state,
    required this.showDivider,
    required this.onTap,
    required this.offset,
  });

  static const _containerHeight = 48.0;
  static final _textStyle = AppTypography.pxBodyMedium.copyWith(color: AppColorLight.pxAction);
  static final _textLoadingStyle = AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray3);

  final LoadingState state;
  final bool showDivider;
  final VoidCallback onTap;
  final double offset;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      if (showDivider) const _TopDivider(),
      _LoadButton(state: state, onTap: onTap, offset: offset),
    ],
  );
}

// Top divider (conditionally shown)
class _TopDivider extends StatelessWidget {
  const _TopDivider();

  @override
  Widget build(BuildContext context) => const Divider(height: 1, color: AppColorLight.gray5);
}

// Load more button with state-dependent text
class _LoadButton extends StatelessWidget {
  const _LoadButton({required this.state, required this.onTap, required this.offset});

  final LoadingState state;
  final VoidCallback onTap;
  final double offset;

  bool get _isIdle => state == LoadingState.idle;

  bool get _isLoading => state == LoadingState.loadingFirstPage || state == LoadingState.loadingNextPage;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColorLight.foregroundWhite,
    child: InkWell(
      onTap: _isIdle ? onTap : null,
      child: Container(
        alignment: Alignment.centerLeft,
        height: LoadModeWidget._containerHeight,
        child: Row(
          children: [
            SizedBox(width: offset),
            if (_isLoading) ...[
              const Center(
                child: PlatformProgressIndicator(color: AppColorLight.gray3, size: 24, lineCount: 8, lineLength: 4),
              ),
            ] else ...[
              Assets.icons.arrowsClockwise.svg(width: 24, height: 24),
            ],
            const SizedBox(width: 8),
            _ButtonText(isIdle: _isIdle, isLoading: _isLoading),
          ],
        ),
      ),
    ),
  );
}

// Button text that changes based on loading state
class _ButtonText extends StatelessWidget {
  const _ButtonText({required this.isIdle, required this.isLoading});

  final bool isIdle;
  final bool isLoading;

  String get _text {
    if (isIdle) {
      return L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_LOAD_MORE');
    } else if (isLoading) {
      return L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_LOADING');
    } else {
      return L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_ALL_LOADED');
    }
  }

  @override
  Widget build(BuildContext context) =>
      Text(_text, style: isLoading ? LoadModeWidget._textLoadingStyle : LoadModeWidget._textStyle);
}
