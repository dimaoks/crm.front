import 'package:flutter/material.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/select_field_type_item.dart';

class SelectFieldTypeGroupItem extends StatelessWidget {
  const SelectFieldTypeGroupItem({super.key, required this.title, required this.children});

  final String title;
  final List<SelectFieldTypeItem> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        Text(
          title,
          style: AppTypography.pxBodyBold.copyWith(color: AppColorLight.gray2),
          textAlign: TextAlign.start,
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: constraints.maxWidth / 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                mainAxisExtent: 32, // This allows for flexible height
              ),
              itemBuilder: (context, index) => children[index],
              itemCount: children.length,
            );
          },
        ),
      ],
    );
  }
}
