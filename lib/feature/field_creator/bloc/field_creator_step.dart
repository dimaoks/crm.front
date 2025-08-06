import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';

part 'field_creator_step.freezed.dart';

@freezed
sealed class FieldCreatorStep with _$FieldCreatorStep {
  const FieldCreatorStep._();

  const factory FieldCreatorStep.selectField() = SelectField;

  const factory FieldCreatorStep.configureSelectedField({required FieldConfiguration fieldConfiguration}) =
      ConfigureSelectedField;

  const factory FieldCreatorStep.setFieldLevelSecurity({required FieldConfiguration fieldConfiguration}) =
      SetFieldLevelSecurity;

  FieldConfiguration? get fieldConfiguration => switch (this) {
    ConfigureSelectedField(:final fieldConfiguration) => fieldConfiguration,
    SetFieldLevelSecurity(:final fieldConfiguration) => fieldConfiguration,
    _ => null,
  };
}
