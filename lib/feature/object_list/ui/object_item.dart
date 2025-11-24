import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/table_item.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/domain/model/object_type.dart';
import 'package:platform_admin/domain/model/table_item_config.dart';
import 'package:platform_admin/feature/object_list/data/object_list_cell_type.dart';

class ObjectItem extends StatelessWidget {
  const ObjectItem({
    super.key,
    required this.item,
    required this.nameWidth,
    required this.apiNameWidth,
    required this.typeWidth,
    required this.descriptionWidth,
    required this.scrollPosition,
  });

  final ObjectMetadata item;

  final double nameWidth;
  final double apiNameWidth;
  final double typeWidth;
  final double descriptionWidth;

  final ValueNotifier<double> scrollPosition;

  @override
  Widget build(BuildContext context) => TableItem<ObjectListCellType>(
    onPressed: () => context.go('./object/${item.apiName}'),
    config: [
      TableItemConfig<ObjectListCellType>(width: nameWidth, type: ObjectListCellType.name),
      TableItemConfig<ObjectListCellType>(width: apiNameWidth, type: ObjectListCellType.apiName),
      TableItemConfig<ObjectListCellType>(width: typeWidth, type: ObjectListCellType.type),
      TableItemConfig<ObjectListCellType>(width: descriptionWidth, type: ObjectListCellType.description),
    ],
    itemBuilder: (ObjectListCellType type) => switch (type) {
      ObjectListCellType.name => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        child: Text(
          item.label,
          style: AppTypography.pxH2.copyWith(color: AppColorLight.pxAction),
          textAlign: TextAlign.start,
        ),
      ),
      ObjectListCellType.apiName => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Text(item.apiName, style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1)),
      ),
      ObjectListCellType.type => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          spacing: 8,
          children: [
            switch (item.type) {
              ObjectType.system => Assets.icons.cube.svg(width: 18, height: 18),
              ObjectType.custom => Assets.icons.shapes.svg(width: 18, height: 18),
            },
            Expanded(
              child: Text(item.type.name, style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1)),
            ),
          ],
        ),
      ),
      ObjectListCellType.description => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Text(item.description, style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1)),
      ),
    },
    scrollPosition: scrollPosition,
  );
}
