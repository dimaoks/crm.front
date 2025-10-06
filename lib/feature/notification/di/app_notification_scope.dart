import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification_bloc.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification_state.dart';
import 'package:platform_admin/feature/notification/ui/app_notification_banner.dart';

class AppNotificationScope extends StatelessWidget {
  const AppNotificationScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => AppNotificationBloc(),
    child: BlocBuilder<AppNotificationBloc, AppNotificationState>(
      builder: (context, state) => Stack(
        children: [
          Positioned.fill(child: child),
          Align(
            alignment: AlignmentGeometry.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                spacing: 6,
                mainAxisSize: MainAxisSize.min,
                children: state.notifications.values
                    .map(
                      (notification) =>
                          AppNotificationBanner(key: ValueKey(notification.uuid), appNotification: notification),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
