import 'package:flutter/material.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/domain/model/field_subtype.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/select_field_type_group_item.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/select_field_type_item.dart';

class SelectFieldTypeGroup extends StatelessWidget {
  const SelectFieldTypeGroup({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      spacing: 16,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        SelectFieldTypeGroupItem(
          title: L10n.of('ADMIN_TOOL.PLATFORM.TEXT_INPUTS'),
          children: const [
            SelectFieldTypeItem(fieldType: FieldSubtype.plainText),
            // SelectFieldTypeItem(fieldType: FieldSubtype.email),
            // SelectFieldTypeItem(fieldType: FieldSubtype.phone),
            // SelectFieldTypeItem(fieldType: FieldSubtype.url),
            // SelectFieldTypeItem(fieldType: FieldSubtype.textArea),
            // SelectFieldTypeItem(fieldType: FieldSubtype.richText),
          ],
        ),

        SelectFieldTypeGroupItem(
          title: L10n.of('ADMIN_TOOL.PLATFORM.NUMBER_INPUTS'),
          children: const [
            SelectFieldTypeItem(fieldType: FieldSubtype.integer),
            SelectFieldTypeItem(fieldType: FieldSubtype.decimal),
          ],
        ),

        SelectFieldTypeGroupItem(
          title: L10n.of('ADMIN_TOOL.PLATFORM.REFERENCE'),
          children: [
            const SelectFieldTypeItem(fieldType: FieldSubtype.association),
            const SelectFieldTypeItem(fieldType: FieldSubtype.composition),
          ],
        ),
        SelectFieldTypeGroupItem(
          title: L10n.of('ADMIN_TOOL.PLATFORM.LISTS_INPUTS'),
          children: const [
            SelectFieldTypeItem(fieldType: FieldSubtype.singleSelect),
            SelectFieldTypeItem(fieldType: FieldSubtype.multiSelect),
          ],
        ),

        SelectFieldTypeGroupItem(
          title: L10n.of('ADMIN_TOOL.PLATFORM.DATE_TIME_INPUTS'),
          children: const [
            SelectFieldTypeItem(fieldType: FieldSubtype.date),
            // SelectFieldTypeItem(fieldType: FieldSubtype.time),
            SelectFieldTypeItem(fieldType: FieldSubtype.dateTime),
          ],
        ),

        SelectFieldTypeGroupItem(
          title: L10n.of('ADMIN_TOOL.PLATFORM.MISC_INPUTS'),
          children: const [
            SelectFieldTypeItem(fieldType: FieldSubtype.boolean),

            // SelectFieldTypeItem(fieldType: FieldType.formula),
          ],
        ),
      ],
    ),
  );
}
