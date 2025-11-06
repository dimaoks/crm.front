import 'package:flutter/material.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/table_item.dart';
import 'package:platform_admin/domain/model/table_item_config.dart';
import 'package:platform_admin/feature/object/data/ols_cell_type.dart';
import 'package:platform_admin/feature/object/data/ols_mock.dart';

class ObjectAccessItem extends StatelessWidget {
  const ObjectAccessItem({
    super.key,
    required this.item,
    required this.nameWidth,
    required this.checkboxWidth,
    required this.onChanged,
    required this.scrollPosition,
    this.disabled = false,
  });

  final OlsMock item;
  final double nameWidth;
  final double checkboxWidth;
  final ValueNotifier<double> scrollPosition;
  final ValueChanged<(OlsCellType, bool)> onChanged;
  final bool disabled;

  @override
  Widget build(BuildContext context) => TableItem<OlsCellType>(
    selected: false,
    config: [
      TableItemConfig<OlsCellType>(width: nameWidth, type: OlsCellType.name),
      TableItemConfig<OlsCellType>(width: checkboxWidth, type: OlsCellType.create),
      TableItemConfig<OlsCellType>(width: checkboxWidth, type: OlsCellType.read),
      TableItemConfig<OlsCellType>(width: checkboxWidth, type: OlsCellType.update),
      TableItemConfig<OlsCellType>(width: checkboxWidth, type: OlsCellType.delete),
      TableItemConfig<OlsCellType>(width: checkboxWidth, type: OlsCellType.viewAll),
      TableItemConfig<OlsCellType>(width: checkboxWidth, type: OlsCellType.modifyAll),
    ],

    itemBuilder: (OlsCellType type) => switch (type) {
      OlsCellType.name => Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Text(item.name, style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1)),
      ),
      OlsCellType.create => _Checkbox(
        label: L10n.of('ADMIN_TOOL.PLATFORM.CREATE'),
        disabled: disabled || item.modifyAll || item.viewAll,
        isSelected: item.create,
        onChanged: (value) => onChanged((OlsCellType.create, value)),
      ),
      OlsCellType.read => _Checkbox(
        label: L10n.of('ADMIN_TOOL.PLATFORM.READ'),
        disabled: disabled || item.modifyAll || item.viewAll,
        isSelected: item.read,
        onChanged: (value) => onChanged((OlsCellType.read, value)),
      ),
      OlsCellType.update => _Checkbox(
        label: L10n.of('ADMIN_TOOL.PLATFORM.UPDATE'),
        disabled: disabled || item.modifyAll || item.viewAll,
        isSelected: item.update,
        onChanged: (value) => onChanged((OlsCellType.update, value)),
      ),
      OlsCellType.delete => _Checkbox(
        label: L10n.of('ADMIN_TOOL.PLATFORM.DELETE'),
        disabled: disabled || item.modifyAll || item.viewAll,
        isSelected: item.delete,
        onChanged: (value) => onChanged((OlsCellType.delete, value)),
      ),
      OlsCellType.viewAll => _Checkbox(
        label: L10n.of('ADMIN_TOOL.PLATFORM.VIEW_ALL'),
        isSelected: item.viewAll,
        disabled: disabled,
        onChanged: (value) => onChanged((OlsCellType.viewAll, value)),
      ),
      OlsCellType.modifyAll => _Checkbox(
        label: L10n.of('ADMIN_TOOL.PLATFORM.MODIFY_ALL'),
        disabled: disabled,
        isSelected: item.modifyAll,
        onChanged: (value) => onChanged((OlsCellType.modifyAll, value)),
      ),
    },
    scrollPosition: scrollPosition,
  );
}

class _Checkbox extends StatefulWidget {
  const _Checkbox({required this.label, required this.isSelected, required this.onChanged, required this.disabled});

  final String label;
  final bool isSelected;
  final bool disabled;
  final ValueChanged<bool> onChanged;

  @override
  State<_Checkbox> createState() => _CheckboxState();
}

class _CheckboxState extends State<_Checkbox> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: widget.disabled ? null : () => widget.onChanged(!widget.isSelected),
    onHover: (value) => setState(() => _isHovering = value),
    child: Container(
      width: 140,
      decoration: BoxDecoration(color: _isHovering ? AppColorLight.pxHoverAccent : AppColorLight.foregroundWhite),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        spacing: 8,
        children: [
          Checkbox(
            value: widget.isSelected,
            onChanged: null,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.compact,
            fillColor: WidgetStateProperty.resolveWith((states) {
              if (widget.disabled) {
                return AppColorLight.disabled;
              } else if (states.contains(WidgetState.selected)) {
                return AppColorLight.pxAction;
              }

              return AppColorLight.pxBackground;
            }),
            side: const BorderSide(color: AppColorLight.gray3),
            checkColor: AppColorLight.foregroundWhite,
          ),
          Text(widget.label, style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1)),
        ],
      ),
    ),
  );
}
