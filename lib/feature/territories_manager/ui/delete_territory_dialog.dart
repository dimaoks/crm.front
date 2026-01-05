import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_filled_button.dart';
import 'package:platform_admin/common/ui/platform_filled_button_color_scheme.dart';
import 'package:platform_admin/common/ui/platform_outlined_button.dart';
import 'package:platform_admin/domain/model/territories/territory_list_item_model.dart';

class DeleteTerritoryDialog extends StatelessWidget {
  const DeleteTerritoryDialog({super.key, required this.item, required this.onDelete});

  static const _maxWidth = 400.0;
  static const _borderRadius = 7.0;
  static const _padding = 24.0;
  static const _spacing = 24.0;

  final TerritoryListItemModel item;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) => Dialog(
    backgroundColor: AppColorLight.foregroundWhite,
    constraints: const BoxConstraints(maxWidth: _maxWidth),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(_borderRadius)),
    shadowColor: AppColorLight.pxShadedBackground,
    child: Padding(
      padding: const EdgeInsets.all(_padding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Title(territoryName: item.name),
          const SizedBox(height: _spacing),
          _Message(territoryName: item.name),
          const SizedBox(height: _spacing),
          _Actions(territoryName: item.name, onDelete: onDelete),
        ],
      ),
    ),
  );
}

// Dialog title
class _Title extends StatelessWidget {
  const _Title({required this.territoryName});

  final String territoryName;

  static final _style = AppTypography.pxH1.copyWith(color: AppColorLight.gray2);

  @override
  Widget build(BuildContext context) => Text(
    L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_DELETE_TERRITORY_TITLE', {'name': territoryName}),
    style: _style,
  );
}

// Dialog message
class _Message extends StatelessWidget {
  const _Message({required this.territoryName});

  final String territoryName;

  static final _style = AppTypography.pxBody.copyWith(color: AppColorLight.gray1);

  @override
  Widget build(BuildContext context) => Text(
    L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_DELETE_TERRITORY_MESSAGE', {'name': territoryName}),
    style: _style,
  );
}

// Action buttons
class _Actions extends StatelessWidget {
  const _Actions({required this.territoryName, required this.onDelete});

  final String territoryName;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      _CancelButton(),
      const SizedBox(width: 12),
      _DeleteButton(territoryName: territoryName, onDelete: onDelete),
    ],
  );
}

// Cancel button
class _CancelButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) => PlatformOutlinedButton(
    label: L10n.of('ADMIN_TOOL.PLATFORM.CANCEL'),
    onPressed: () => Navigator.of(context).pop(),
  );
}

// Delete button
class _DeleteButton extends StatelessWidget {
  const _DeleteButton({required this.territoryName, required this.onDelete});

  final String territoryName;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) => PlatformFilledButton(
    label: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_DELETE_TERRITORY_TITLE', {'name': territoryName}),
    onPressed: onDelete,
    icon: Assets.icons.trash,
    colorScheme: PlatformFilledButtonColorScheme.red,
  );
}
