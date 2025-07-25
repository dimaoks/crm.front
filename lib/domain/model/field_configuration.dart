import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/field_permission.dart';

part 'field_configuration.freezed.dart';

@freezed
sealed class FieldConfiguration with _$FieldConfiguration {
  const FieldConfiguration._({
    required this.label,
    required this.description,
    required this.type,
    required this.subtype,
    required this.required,
  });

  const factory FieldConfiguration.plainText({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default('PlainText') String subtype,
    @Default(10) int maxLength,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = PlainTextFieldConfiguration;

  const factory FieldConfiguration.email({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default('Email') String subtype,
    @Default(true) bool unique,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = EmailFieldConfiguration;

  const factory FieldConfiguration.phone({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default('Phone') String subtype,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = PhoneFieldConfiguration;

  @override
  final String label;
  @override
  final String description;
  @override
  final String type;
  @override
  final String subtype;
  @override
  final bool required;

  String get apiName => '${label}__c';

  Map<String, dynamic> get config => switch (this) {
    PlainTextFieldConfiguration(:final maxLength) => {'maxLength': maxLength},
    EmailFieldConfiguration(:final unique) => {'unique': unique},
    PhoneFieldConfiguration() => {},
  };

  Map<String, dynamic> toJson() {
    return {
      "label": label,
      "apiName": apiName,
      "description": description,
      "required": required,
      "type": type,
      "subtype": subtype,
      "config": config,
      'permissions': permissions.entries.map((e) => e.value.toJson()).toList(),
    };
  }
}
