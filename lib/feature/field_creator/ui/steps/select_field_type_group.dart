import 'package:flutter/material.dart';
import 'package:platform_admin/domain/model/field_type.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/select_field_type_group_item.dart';
import 'package:platform_admin/feature/field_creator/ui/steps/select_field_type_item.dart';

class SelectFieldTypeGroup extends StatelessWidget {
  const SelectFieldTypeGroup({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        spacing: 16,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          SelectFieldTypeGroupItem(
            title: 'Text inputs',
            children: [
              SelectFieldTypeItem(fieldType: FieldType.plainText),
              SelectFieldTypeItem(fieldType: FieldType.email),
              SelectFieldTypeItem(fieldType: FieldType.phone),
              SelectFieldTypeItem(fieldType: FieldType.url),
              SelectFieldTypeItem(fieldType: FieldType.textArea),
              SelectFieldTypeItem(fieldType: FieldType.richText),
            ],
          ),

          SelectFieldTypeGroupItem(
            title: 'Number inputs',
            children: [
              SelectFieldTypeItem(fieldType: FieldType.integer),
              SelectFieldTypeItem(fieldType: FieldType.decimal),
            ],
          ),

          SelectFieldTypeGroupItem(
            title: 'Reference',
            children: [SelectFieldTypeItem(fieldType: FieldType.reference)],
          ),

          SelectFieldTypeGroupItem(
            title: 'Lists',
            children: [
              SelectFieldTypeItem(fieldType: FieldType.singleSelect),
              SelectFieldTypeItem(fieldType: FieldType.multiSelect),
            ],
          ),

          SelectFieldTypeGroupItem(
            title: 'Date and time',
            children: [
              SelectFieldTypeItem(fieldType: FieldType.date),
              SelectFieldTypeItem(fieldType: FieldType.time),
              SelectFieldTypeItem(fieldType: FieldType.dateTime),
            ],
          ),

          SelectFieldTypeGroupItem(
            title: 'Misc',
            children: [
              SelectFieldTypeItem(fieldType: FieldType.boolean),

              // SelectFieldTypeItem(fieldType: FieldType.formula),
            ],
          ),
        ],
      ),
    );
  }
}
