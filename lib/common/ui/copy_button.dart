import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification_bloc.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification_event.dart';
import 'package:uuid/uuid.dart';

class CopyButton extends StatelessWidget {
  const CopyButton({super.key, required this.textToCopy, this.notificationMessage});

  final String textToCopy;
  final String? notificationMessage;

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(7),
    onTap: () {
      Clipboard.setData(ClipboardData(text: textToCopy));

      final message = notificationMessage;
      if (message == null) return;

      context.read<AppNotificationBloc>().add(
        AppNotificationEvent.showNotification(
          notification: AppNotification.success(uuid: const Uuid().v4(), title: message),
        ),
      );
    },
    child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: AppColorLight.pxAction),
      ),
      width: 40,
      height: 32,
      child: Center(child: Assets.icons.copy.svg(width: 24, height: 24)),
    ),
  );
}
