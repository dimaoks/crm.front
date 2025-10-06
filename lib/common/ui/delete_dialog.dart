import 'package:flutter/material.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_filled_button.dart';
import 'package:platform_admin/common/ui/platform_outlined_button.dart';

class DeleteDialog extends StatelessWidget {
  const DeleteDialog({super.key, this.onDelete});

  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) => Dialog(
    backgroundColor: AppColorLight.foregroundWhite,
    constraints: const BoxConstraints(maxWidth: 400),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
    shadowColor: AppColorLight.pxShadedBackground,
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            L10n.of('ADMIN_TOOL.PLATFORM.DELETE_RECORD'),
            style: AppTypography.pxH1.copyWith(color: AppColorLight.gray2),
          ),
          const SizedBox(height: 16),
          Text(
            L10n.of('ADMIN_TOOL.PLATFORM.DELETE_CONFIRMATION'),
            style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            spacing: 8,
            children: [
              PlatformOutlinedButton(
                label: L10n.of('ADMIN_TOOL.PLATFORM.CANCEL'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              PlatformFilledButton(
                label: L10n.of('ADMIN_TOOL.PLATFORM.OK').toUpperCase(),
                onPressed: () {
                  Navigator.of(context).pop();
                  onDelete?.call();
                },
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
