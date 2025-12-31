import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/theme/app_shadows.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification_bloc.dart';
import 'package:platform_admin/feature/territory_model_creator/di/territory_model_creator_scope.dart';

class TerritoryModelCreatorScreen extends StatefulWidget {
  const TerritoryModelCreatorScreen({super.key});

  @override
  State<TerritoryModelCreatorScreen> createState() => _TerritoryModelCreatorScreenState();

  static Future<void> show({required BuildContext context, TerritoryModel? territory}) => showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.transparent,
    useRootNavigator: false,
    builder: (_) => BlocProvider.value(
      value: context.read<AppNotificationBloc>(),
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: Align(
          alignment: Alignment.centerRight,
          child: Container(
            width: MediaQuery.of(context).size.width * 0.4,
            height: MediaQuery.of(context).size.height,
            padding: const EdgeInsets.only(right: 16, top: 16, bottom: 16),
            decoration: const BoxDecoration(boxShadow: AppShadows.overlayBoxShadow),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: TerritoryModelCreatorScope(territory: territory, child: const TerritoryModelCreatorScreen()),
            ),
          ),
        ),
      ),
    ),
  );
}

class _TerritoryModelCreatorScreenState extends State<TerritoryModelCreatorScreen> {
  @override
  Widget build(BuildContext context) => Container(height: 100, color: Colors.red);
}
