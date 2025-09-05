import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/table_item.dart';
import 'package:platform_admin/domain/model/field_metadata.dart';
import 'package:platform_admin/domain/model/table_item_config.dart';
import 'package:platform_admin/feature/object/bloc/object_bloc.dart';
import 'package:platform_admin/feature/object/bloc/object_event.dart';
import 'package:platform_admin/feature/object/data/object_cell_type.dart';

class FieldItem extends StatelessWidget {
  const FieldItem({
    super.key,
    required this.item,
    required this.selected,
    required this.nameWidth,
    required this.apiNameWidth,
    required this.typeWidth,
    required this.scrollPosition,
  });

  final FieldMetadata item;
  final bool selected;

  final double nameWidth;
  final double apiNameWidth;
  final double typeWidth;

  final ValueNotifier<double> scrollPosition;

  @override
  Widget build(BuildContext context) => TableItem<ObjectCellType>(
    selected: selected,
    config: [
      TableItemConfig<ObjectCellType>(width: nameWidth, type: ObjectCellType.label),
      TableItemConfig<ObjectCellType>(width: apiNameWidth, type: ObjectCellType.apiName),
      TableItemConfig<ObjectCellType>(width: typeWidth, type: ObjectCellType.type),
    ],
    onPressed: () => context.read<ObjectBloc>().add(ObjectEvent.selectField(field: item)),
    itemBuilder: (ObjectCellType type) => switch (type) {
      ObjectCellType.label => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        child: Row(
          spacing: 8,
          children: [
            Checkbox(
              value: selected,
              onChanged: null,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
              fillColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return AppColorLight.pxAction;
                }
                return AppColorLight.pxBackground;
              }),
              side: const BorderSide(color: AppColorLight.gray3),
              checkColor: AppColorLight.foregroundWhite,
            ),
            Expanded(
              child: Text(
                item.label,
                style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
                textAlign: TextAlign.start,
              ),
            ),
          ],
        ),
      ),
      ObjectCellType.apiName => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Text(item.apiName, style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1)),
      ),
      ObjectCellType.type => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          spacing: 8,
          children: [
            item.subtype?.icon.svg(width: 14, height: 14) ?? const SizedBox.shrink(),
            Expanded(
              child: Text(item.subtype?.label ?? '', style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1)),
            ),
          ],
        ),
      ),
    },
    scrollPosition: scrollPosition,
  );
}
