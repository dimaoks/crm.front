import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';

part 'field_creator_step.freezed.dart';

@freezed
sealed class FieldCreatorStep with _$FieldCreatorStep {
  const FieldCreatorStep._();

  const factory FieldCreatorStep.selectField({FieldConfiguration? fieldConfiguration}) = SelectField;

  const factory FieldCreatorStep.configureSelectedField({required FieldConfiguration fieldConfiguration}) =
      ConfigureSelectedField;

  const factory FieldCreatorStep.setFieldLevelSecurity({required FieldConfiguration fieldConfiguration}) =
      SetFieldLevelSecurity;

  const factory FieldCreatorStep.editSelectedField({
    required FieldConfiguration fieldConfiguration,
    required FieldConfiguration originalFieldConfiguration,
  }) = EditSelectedField;

  bool get valid => switch (this) {
    SelectField() => true,
    ConfigureSelectedField() => switch (fieldConfiguration) {
      PlainTextFieldConfiguration(:final maxLength, :final label) =>
        label.isNotEmpty && (maxLength == null || maxLength > 0),
      EmailFieldConfiguration(:final label) => label.isNotEmpty,
      PhoneFieldConfiguration(:final label) => label.isNotEmpty,
      UrlFieldConfiguration(:final label) => label.isNotEmpty,
      TextAreaFieldConfiguration(:final label, :final maxLength) =>
        label.isNotEmpty && (maxLength == null || maxLength > 0),
      RichTextFieldConfiguration(:final label) => label.isNotEmpty,
      IntegerFieldConfiguration(:final label) => label.isNotEmpty,
      DecimalFieldConfiguration(:final label) => label.isNotEmpty,
      // &&
      //     switch (displayFormat) {
      //       CurrencyDisplayFormat(:final precision, :final scale) => precision > 0 && scale >= 0,
      //       DecimalDisplayFormat(:final precision, :final scale) => precision > 0 && scale >= 0,
      //     }
      BooleanFieldConfiguration(:final label) => label.isNotEmpty,
      DateFieldConfiguration(:final label) => label.isNotEmpty,
      DateTimeFieldConfiguration(:final label) => label.isNotEmpty,
      TimeFieldConfiguration(:final label) => label.isNotEmpty,
      AssociationFieldConfiguration(:final label, :final targetObject) => label.isNotEmpty && targetObject != null,
      CompositionFieldConfiguration(:final label, :final targetObject) => label.isNotEmpty && targetObject != null,
      SingleSelectFieldConfiguration(:final label, :final picklist) => label.isNotEmpty && picklist.options.isNotEmpty,
      MultiSelectFieldConfiguration(:final label, :final picklist) => label.isNotEmpty && picklist.options.isNotEmpty,
      null => false,
    },
    SetFieldLevelSecurity() => true,
    EditSelectedField(:final fieldConfiguration, :final originalFieldConfiguration) =>
      fieldConfiguration.label.isNotEmpty &&
              (fieldConfiguration.label != originalFieldConfiguration.label ||
                  fieldConfiguration.description != originalFieldConfiguration.description ||
                  !const DeepCollectionEquality().equals(
                    fieldConfiguration.permissions.values.toList(),
                    originalFieldConfiguration.permissions.values.toList(),
                  )) ||
          (fieldConfiguration is MultiSelectFieldConfiguration &&
              originalFieldConfiguration is MultiSelectFieldConfiguration &&
              !const DeepCollectionEquality().equals(
                fieldConfiguration.picklist.options,
                originalFieldConfiguration.picklist.options,
              )) ||
          (fieldConfiguration is SingleSelectFieldConfiguration &&
              originalFieldConfiguration is SingleSelectFieldConfiguration &&
              !const DeepCollectionEquality().equals(
                fieldConfiguration.picklist.options,
                originalFieldConfiguration.picklist.options,
              )),
  };
}
