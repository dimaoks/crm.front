import 'package:flutter/material.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_state.dart';

class LoadModeWidget extends StatelessWidget {
  const LoadModeWidget({super.key, required this.state, required this.showDivider, required this.onTap});

  static const _containerHeight = 48.0;
  static final _textStyle = AppTypography.pxBodyMedium.copyWith(color: AppColorLight.pxAction);

  final LoadingState state;
  final bool showDivider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      if (showDivider) const _TopDivider(),
      _LoadButton(state: state, onTap: onTap),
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
  const _LoadButton({required this.state, required this.onTap});

  final LoadingState state;
  final VoidCallback onTap;

  bool get _isIdle => state == LoadingState.idle;

  bool get _isLoading => state == LoadingState.loadingFirstPage || state == LoadingState.loadingNextPage;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColorLight.foregroundWhite,
    child: InkWell(
      onTap: _isIdle ? onTap : null,
      child: Container(
        alignment: Alignment.center,
        height: LoadModeWidget._containerHeight,
        child: _ButtonText(isIdle: _isIdle, isLoading: _isLoading),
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
  Widget build(BuildContext context) => Text(_text, style: LoadModeWidget._textStyle);
}
