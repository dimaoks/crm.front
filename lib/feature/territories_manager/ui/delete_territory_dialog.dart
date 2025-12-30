import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_filled_button.dart';
import 'package:platform_admin/common/ui/platform_outlined_button.dart';
import 'package:platform_admin/domain/model/territories/territory_list_item_model.dart';

class DeleteTerritoryDialog extends StatefulWidget {
  const DeleteTerritoryDialog({super.key, required this.item, required this.onDelete});

  final TerritoryListItemModel item;
  final VoidCallback onDelete;

  @override
  State<DeleteTerritoryDialog> createState() => _DeleteTerritoryDialogState();
}

class _DeleteTerritoryDialogState extends State<DeleteTerritoryDialog> {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_DELETE_TERRITORY_TITLE', {'name': widget.item.name}),
            style: AppTypography.pxH1.copyWith(color: AppColorLight.gray2),
          ),
          const SizedBox(height: 24),
          Text(
            L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_DELETE_TERRITORY_MESSAGE', {'name': widget.item.name}),
            style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
          ),
          const SizedBox(height: 24),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              PlatformOutlinedButton(
                label: L10n.of('ADMIN_TOOL.PLATFORM.CANCEL'),
                onPressed: () => Navigator.of(context).pop(),
              ),
              const SizedBox(width: 12),
              PlatformFilledButton(
                label: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_DELETE_TERRITORY_TITLE', {
                  'name': widget.item.name,
                }),
                onPressed: widget.onDelete,
                icon: Assets.icons.trash,
                colorScheme: PlatformFilledButtonColorScheme.red,
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
