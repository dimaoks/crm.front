import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/domain/model/display_format.dart';
import 'package:platform_admin/domain/model/field.dart';
import 'package:platform_admin/domain/model/field_permission.dart';
import 'package:platform_admin/domain/model/field_type.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/domain/model/on_delete_action.dart';
import 'package:platform_admin/domain/model/picklist.dart';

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

  factory FieldConfiguration.fromFieldType(FieldType fieldType) => switch (fieldType) {
    FieldType.plainText => const FieldConfiguration.plainText(),
    FieldType.email => const FieldConfiguration.email(),
    FieldType.phone => const FieldConfiguration.phone(),
    FieldType.url => const FieldConfiguration.url(),
    FieldType.textArea => const FieldConfiguration.textArea(),
    FieldType.richText => const FieldConfiguration.richText(),
    FieldType.integer => const FieldConfiguration.integer(),
    FieldType.decimal => const FieldConfiguration.decimal(),
    FieldType.boolean => const FieldConfiguration.boolean(),
    FieldType.date => const FieldConfiguration.date(),
    FieldType.dateTime => const FieldConfiguration.dateTime(),
    FieldType.time => const FieldConfiguration.time(),
    FieldType.reference => const FieldConfiguration.reference(),
    FieldType.singleSelect => const FieldConfiguration.singleSelect(),
    FieldType.multiSelect => const FieldConfiguration.multiSelect(),
  };

  const factory FieldConfiguration.plainText({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default('PlainText') String subtype,
    @Default(10) int maxLength,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = PlainTextFieldConfiguration;

  const factory FieldConfiguration.email({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default('Email') String subtype,
    @Default(true) bool unique,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = EmailFieldConfiguration;

  const factory FieldConfiguration.phone({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default('Phone') String subtype,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = PhoneFieldConfiguration;

  const factory FieldConfiguration.url({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default('URL') String subtype,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = UrlFieldConfiguration;

  const factory FieldConfiguration.textArea({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default('TextArea') String subtype,
    @Default(1000) int maxLength,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = TextAreaFieldConfiguration;

  const factory FieldConfiguration.richText({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default('RichText') String subtype,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = RichTextFieldConfiguration;

  const factory FieldConfiguration.integer({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Number') String type,
    @Default('Integer') String subtype,
    @Default(0) int minValue,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = IntegerFieldConfiguration;

  const factory FieldConfiguration.decimal({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Number') String type,
    @Default('Decimal') String subtype,
    @Default(DisplayFormat.decimal()) DisplayFormat displayFormat,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = DecimalFieldConfiguration;

  const factory FieldConfiguration.boolean({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Boolean') String type,
    @Default('Checkbox') String subtype,
    @Default(false) bool defaultValue,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = BooleanFieldConfiguration;

  const factory FieldConfiguration.date({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('DateTime') String type,
    @Default('Date') String subtype,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = DateFieldConfiguration;

  const factory FieldConfiguration.dateTime({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('DateTime') String type,
    @Default('DateTime') String subtype,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = DateTimeFieldConfiguration;

  const factory FieldConfiguration.time({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('DateTime') String type,
    @Default('Time') String subtype,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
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
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
  }) = ReferenceFieldConfiguration;

  const factory FieldConfiguration.singleSelect({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default(true) bool restrictToList,
    @Default('Picklist') String type,
    @Default('MultiSelect') String subtype,
    @Default(<Picklist>[]) List<Picklist> values,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(Picklist(id: '', name: 'Create a custom set…', options: [])) Picklist picklist,
  }) = SingleSelectFieldConfiguration;

  const factory FieldConfiguration.multiSelect({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default(true) bool restrictToList,
    @Default('Picklist') String type,
    @Default('SingleSelect') String subtype,
    @Default(<Picklist>[]) List<Picklist> values,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(Picklist(id: '', name: 'Create a custom set…', options: [])) Picklist picklist,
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

  String get name => switch (this) {
    PlainTextFieldConfiguration() => 'Plain Text',
    EmailFieldConfiguration() => 'Email',
    PhoneFieldConfiguration() => 'Phone',
    UrlFieldConfiguration() => 'URL',
    TextAreaFieldConfiguration() => 'Text Area',
    RichTextFieldConfiguration() => 'Rich Text',
    IntegerFieldConfiguration() => 'Integer',
    BooleanFieldConfiguration() => 'Boolean',
    DateFieldConfiguration() => 'Date',
    DateTimeFieldConfiguration() => 'DateTime',
    TimeFieldConfiguration() => 'Time',
    ReferenceFieldConfiguration() => 'Lookup',
    SingleSelectFieldConfiguration() => 'Single Select',
    MultiSelectFieldConfiguration() => 'Multi Select',
    DecimalFieldConfiguration() => 'Decimal',
  };

  SvgGenImage? get icon => switch (this) {
    PlainTextFieldConfiguration() => Assets.icons.textbox,
    EmailFieldConfiguration() => Assets.icons.at,
    PhoneFieldConfiguration() => Assets.icons.phone,
    UrlFieldConfiguration() => Assets.icons.link,
    TextAreaFieldConfiguration() => Assets.icons.article,
    RichTextFieldConfiguration() => Assets.icons.textT,
    IntegerFieldConfiguration() => Assets.icons.numberZero,
    BooleanFieldConfiguration() => Assets.icons.toggleRight,
    DateFieldConfiguration() => Assets.icons.calendarDots,
    DateTimeFieldConfiguration() => Assets.icons.calendarClock,
    TimeFieldConfiguration() => Assets.icons.clock,
    ReferenceFieldConfiguration() => Assets.icons.listMagnifyingGlass,
    SingleSelectFieldConfiguration() => Assets.icons.listCheck,
    MultiSelectFieldConfiguration() => Assets.icons.listChecks,
    DecimalFieldConfiguration() => Assets.icons.numberDecimal,
  };

  Map<String, dynamic> get config => switch (this) {
    PlainTextFieldConfiguration(:final maxLength) => {'maxLength': maxLength},
    EmailFieldConfiguration(:final unique) => {'unique': unique},
    PhoneFieldConfiguration() => {},
    UrlFieldConfiguration() => {},
    TextAreaFieldConfiguration(:final maxLength) => {'maxLength': maxLength},
    RichTextFieldConfiguration() => {},
    IntegerFieldConfiguration(:final minValue) => {'minValue': minValue},
    DecimalFieldConfiguration(:final displayFormat) => switch (displayFormat) {
      CurrencyDisplayFormat(:final precision, :final scale, :final currencyCode) => {
        'precision': precision,
        'scale': scale,
        'displayFormat': 'Currency',
        'currencyCode': currencyCode.toJson(),
      },
      DecimalDisplayFormat(:final precision, :final scale) => {'precision': precision, 'scale': scale},
    },

    //       "precision": 18,
    // "scale": 2,
    // "displayFormat": "Currency",
    // "currencyCode": "USD"
    DateFieldConfiguration() => {},
    DateTimeFieldConfiguration() => {},
    TimeFieldConfiguration() => {},
    BooleanFieldConfiguration(:final defaultValue) => {'defaultValue': defaultValue},
    ReferenceFieldConfiguration(:final targetObject, :final onDeleteAction) => {
      if (targetObject != null) 'targetObject': targetObject.apiName,
      'onDeleteAction': onDeleteAction.name,
    },
    SingleSelectFieldConfiguration(:final restrictToList, :final picklist) => {
      if (restrictToList) 'restrictToList': restrictToList,
      if (restrictToList)
        'valueSet': [
          {'label': 'Cardiology', 'apiValue': 'Cardiology', 'isDefault': false},
          {'label': 'Oncology', 'apiValue': 'Oncology', 'isDefault': false},
          {'label': 'Neurology', 'apiValue': 'Neurology', 'isDefault': false},
        ]
      else if (picklist.id.isNotEmpty)
        'valueSetId': picklist.id,
    },
    MultiSelectFieldConfiguration(:final restrictToList, :final picklist) => {
      if (restrictToList) 'restrictToList': restrictToList,
      if (!restrictToList)
        'valueSet': [
          {'label': 'Cardiology', 'apiValue': 'Cardiology', 'isDefault': false},
          {'label': 'Oncology', 'apiValue': 'Oncology', 'isDefault': false},
          {'label': 'Neurology', 'apiValue': 'Neurology', 'isDefault': false},
        ]
      else if (picklist.id.isNotEmpty)
        'valueSetId': picklist.id,
    },
  };

  Map<String, dynamic> toJson() => {
    'label': label,
    'apiName': apiName,
    'description': description,
    'required': required,
    'type': type,
    'subtype': subtype,
    'config': config,
    'permissions': permissions.entries.map((e) => e.value.toJson()).toList(),
  };
}
