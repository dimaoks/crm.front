import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/domain/model/field_type.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';

class SelectFieldTypeItem extends StatelessWidget {
  const SelectFieldTypeItem({super.key, required this.fieldType});

  final FieldType fieldType;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.read<FieldCreatorBloc>().add(FieldCreatorEvent.selectFieldType(fieldType: fieldType)),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColorLight.pxSubtleShadeBorders,
            width: 1,
            strokeAlign: BorderSide.strokeAlignInside,
          ),
          color: AppColorLight.pxHoverAccent,
          borderRadius: BorderRadius.circular(4),
          boxShadow: [BoxShadow(color: Color(0x1A536BFF), blurRadius: 1, spreadRadius: 0, offset: const Offset(0, 1))],
        ),
        child: Row(
          children: [
            SizedBox.square(
              dimension: 20,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColorLight.gray4, width: 1),
                ),
              ),
            ),
            SizedBox(width: 8),
            Padding(padding: const EdgeInsets.only(right: 4), child: fieldType.icon.svg(width: 18, height: 18)),
            Text(fieldType.label, style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1)),
          ],
        ),
      ),
    );
  }
}
