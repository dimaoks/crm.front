import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/field_permission.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/domain/model/on_delete_action.dart';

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

  const factory FieldConfiguration.url({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default('URL') String subtype,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = UrlFieldConfiguration;

  const factory FieldConfiguration.textArea({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default('TextArea') String subtype,
    @Default(1000) int maxLength,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = TextAreaFieldConfiguration;

  const factory FieldConfiguration.richText({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default('RichText') String subtype,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = RichTextFieldConfiguration;

  const factory FieldConfiguration.integer({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Number') String type,
    @Default('Integer') String subtype,
    @Default(0) int minValue,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = IntegerFieldConfiguration;

  const factory FieldConfiguration.boolean({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Boolean') String type,
    @Default('Checkbox') String subtype,
    @Default(false) bool defaultValue,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = BooleanFieldConfiguration;

  const factory FieldConfiguration.date({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('DateTime') String type,
    @Default('Date') String subtype,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = DateFieldConfiguration;

  const factory FieldConfiguration.dateTime({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('DateTime') String type,
    @Default('DateTime') String subtype,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = DateTimeFieldConfiguration;

  const factory FieldConfiguration.time({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('DateTime') String type,
    @Default('Time') String subtype,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = TimeFieldConfiguration;

  const factory FieldConfiguration.reference({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Reference') String type,
    @Default('Lookup') String subtype,
    @Default(<ObjectMetadata>[]) List<ObjectMetadata> targetObjects,
    ObjectMetadata? targetObject,
    @Default(OnDeleteAction.setNull) OnDeleteAction onDeleteAction,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = ReferenceFieldConfiguration;

  const factory FieldConfiguration.singleSelect({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Picklist') String type,
    @Default('MultiSelect') String subtype,
    @Default(false) bool useGlobalPicklist,
    String? globalPicklistName,
    @Default(<String>[]) List<String> values,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = SingleSelectFieldConfiguration;

  const factory FieldConfiguration.multiSelect({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Picklist') String type,
    @Default('SingleSelect') String subtype,
    @Default(false) bool useGlobalPicklist,
    String? globalPicklistName,
    @Default(<String>[]) List<String> values,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = MultiSelectFieldConfiguration;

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
    UrlFieldConfiguration() => {},
    TextAreaFieldConfiguration(:final maxLength) => {'maxLength': maxLength},
    RichTextFieldConfiguration() => {},
    IntegerFieldConfiguration(:final minValue) => {"minValue": minValue},
    DateFieldConfiguration() => {},
    DateTimeFieldConfiguration() => {},
    TimeFieldConfiguration() => {},
    BooleanFieldConfiguration(:final defaultValue) => {'defaultValue': defaultValue},
    ReferenceFieldConfiguration(:final targetObject, :final onDeleteAction) => {
      if (targetObject != null) 'targetObject': targetObject.apiName,
      'onDeleteAction': onDeleteAction.name,
    },
    SingleSelectFieldConfiguration(:final useGlobalPicklist, :final globalPicklistName) => {
      if (useGlobalPicklist) 'pickList': globalPicklistName,
      if (!useGlobalPicklist) ...{
        "restrictToList": true,
        "valueSet": [
          {"label": "Cardiology", "apiValue": "Cardiology", "isDefault": false},
          {"label": "Oncology", "apiValue": "Oncology", "isDefault": false},
          {"label": "Neurology", "apiValue": "Neurology", "isDefault": false},
        ],
      },
    },
    MultiSelectFieldConfiguration(:final useGlobalPicklist, :final globalPicklistName) => {
      if (useGlobalPicklist) 'pickList': globalPicklistName,
      if (!useGlobalPicklist) ...{
        "restrictToList": true,
        "valueSet": [
          {"label": "Cardiology", "apiValue": "Cardiology", "isDefault": false},
          {"label": "Oncology", "apiValue": "Oncology", "isDefault": false},
          {"label": "Neurology", "apiValue": "Neurology", "isDefault": false},
        ],
      },
    },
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
