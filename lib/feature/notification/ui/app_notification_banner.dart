import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_filled_button.dart';
import 'package:platform_admin/common/ui/platform_filled_button_color_scheme.dart';
import 'package:platform_admin/common/ui/platform_progress_indicator.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification_bloc.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification_event.dart';

class AppNotificationBanner extends StatefulWidget {
  const AppNotificationBanner({super.key, required this.appNotification});

  final AppNotification appNotification;

  @override
  State<AppNotificationBanner> createState() => _AppNotificationBannerState();
}

class _AppNotificationBannerState extends State<AppNotificationBanner> {
  Timer? _timer;

  late final _bloc = context.read<AppNotificationBloc>();

  @override
  void initState() {
    if (widget.appNotification.autoDismiss) {
      _timer = Timer(Duration(seconds: widget.appNotification.durationSeconds ?? 3), _dismissNotification);
    }
    super.initState();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _dismissNotification() {
    _bloc.add(AppNotificationEvent.hideNotification(uuid: widget.appNotification.uuid));
    _timer?.cancel();
  }

  @override
  Widget build(BuildContext context) => Material(
    color: AppColorLight.pXGray1Translucent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(11),
      side: const BorderSide(color: AppColorLight.gray1),
    ),
    child: Padding(
      padding: const EdgeInsets.only(left: 8, top: 4, bottom: 4, right: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.appNotification.isWarning)
            Padding(padding: const EdgeInsets.only(right: 8), child: Assets.icons.warning.svg(width: 24, height: 24)),
          Text(widget.appNotification.title, style: AppTypography.pxBody.copyWith(color: AppColorLight.gray6)),
          if (widget.appNotification.isLoading)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 11).copyWith(left: 16, right: 8),
              child: const PlatformProgressIndicator(
                size: 16,
                lineWidth: 2.5,
                lineLength: 3,
                lineCount: 8,
                color: AppColorLight.foregroundWhite,
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: PlatformFilledButton(
                label: L10n.of('ADMIN_TOOL.PLATFORM.HIDE'),
                onPressed: _dismissNotification,
                colorScheme: PlatformFilledButtonColorScheme.black,
              ),
            ),
        ],
      ),
    ),
  );
}
