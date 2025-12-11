import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/data/model/picklist_option_dto.dart';
import 'package:platform_admin/domain/model/display_format.dart';
import 'package:platform_admin/domain/model/field.dart';
import 'package:platform_admin/domain/model/field_metadata.dart';
import 'package:platform_admin/domain/model/field_permission.dart';
import 'package:platform_admin/domain/model/field_subtype.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/domain/model/picklist.dart';
import 'package:platform_admin/domain/model/picklist_option.dart';
import 'package:platform_admin/domain/model/reference_type_policy.dart';

part 'field_configuration.freezed.dart';

@freezed
sealed class FieldConfiguration with _$FieldConfiguration {
  const FieldConfiguration._({
    required this.label,
    required this.description,
    required this.type,
    required this.subtype,
    required this.required,
    required this.alreadyCreated,
    required this.apiName,
  });

  factory FieldConfiguration.fromFieldType(FieldSubtype fieldType) => switch (fieldType) {
    FieldSubtype.plainText => const FieldConfiguration.plainText(),
    FieldSubtype.email => const FieldConfiguration.email(),
    FieldSubtype.phone => const FieldConfiguration.phone(),
    FieldSubtype.url => const FieldConfiguration.url(),
    FieldSubtype.textArea => const FieldConfiguration.textArea(),
    FieldSubtype.richText => const FieldConfiguration.richText(),
    FieldSubtype.integer => const FieldConfiguration.integer(),
    FieldSubtype.decimal => const FieldConfiguration.decimal(),
    FieldSubtype.boolean => const FieldConfiguration.boolean(),
    FieldSubtype.date => const FieldConfiguration.date(),
    FieldSubtype.dateTime => const FieldConfiguration.dateTime(),
    FieldSubtype.time => const FieldConfiguration.time(),
    FieldSubtype.association => const FieldConfiguration.association(),
    FieldSubtype.composition => const FieldConfiguration.composition(),
    FieldSubtype.singleSelect => const FieldConfiguration.singleSelect(),
    FieldSubtype.multiSelect => const FieldConfiguration.multiSelect(),
  };

  const factory FieldConfiguration.plainText({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default(FieldSubtype.plainText) FieldSubtype subtype,
    @Default('') String apiName,
    @Default(false) bool isLabel,
    int? maxLength,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(false) bool alreadyCreated,
  }) = PlainTextFieldConfiguration;

  const factory FieldConfiguration.email({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default(FieldSubtype.email) FieldSubtype subtype,
    @Default('') String apiName,
    @Default(false) bool unique,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(false) bool alreadyCreated,
  }) = EmailFieldConfiguration;

  const factory FieldConfiguration.phone({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default(FieldSubtype.phone) FieldSubtype subtype,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(false) bool alreadyCreated,
    @Default('') String apiName,
  }) = PhoneFieldConfiguration;

  const factory FieldConfiguration.url({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default(FieldSubtype.url) FieldSubtype subtype,
    @Default('') String apiName,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(false) bool alreadyCreated,
  }) = UrlFieldConfiguration;

  const factory FieldConfiguration.textArea({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default(FieldSubtype.textArea) FieldSubtype subtype,
    @Default('') String apiName,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(false) bool alreadyCreated,
    int? maxLength,
  }) = TextAreaFieldConfiguration;

  const factory FieldConfiguration.richText({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Text') String type,
    @Default(FieldSubtype.richText) FieldSubtype subtype,
    @Default('') String apiName,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(false) bool alreadyCreated,
  }) = RichTextFieldConfiguration;

  const factory FieldConfiguration.integer({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Number') String type,
    @Default(FieldSubtype.integer) FieldSubtype subtype,
    @Default(0) int minValue,
    @Default('') String apiName,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(false) bool alreadyCreated,
  }) = IntegerFieldConfiguration;

  const factory FieldConfiguration.decimal({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Number') String type,
    @Default(FieldSubtype.decimal) FieldSubtype subtype,
    @Default(DisplayFormat.decimal()) DisplayFormat displayFormat,
    @Default('') String apiName,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(false) bool alreadyCreated,
  }) = DecimalFieldConfiguration;

  const factory FieldConfiguration.boolean({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Boolean') String type,
    @Default(FieldSubtype.boolean) FieldSubtype subtype,
    @Default(false) bool defaultValue,
    @Default('') String apiName,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(false) bool alreadyCreated,
  }) = BooleanFieldConfiguration;

  const factory FieldConfiguration.date({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('DateTime') String type,
    @Default(FieldSubtype.date) FieldSubtype subtype,
    @Default('') String apiName,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(false) bool alreadyCreated,
  }) = DateFieldConfiguration;

  const factory FieldConfiguration.dateTime({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('DateTime') String type,
    @Default(FieldSubtype.dateTime) FieldSubtype subtype,
    @Default('') String apiName,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(false) bool alreadyCreated,
  }) = DateTimeFieldConfiguration;

  const factory FieldConfiguration.time({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('DateTime') String type,
    @Default(FieldSubtype.time) FieldSubtype subtype,
    @Default('') String apiName,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(false) bool alreadyCreated,
  }) = TimeFieldConfiguration;

  const factory FieldConfiguration.association({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Reference') String type,
    @Default(FieldSubtype.association) FieldSubtype subtype,
    @Default(<ObjectMetadata>[]) List<ObjectMetadata> targetObjects,
    ObjectMetadata? targetObject,
    @Default(ReferenceTypePolicy.noAction) ReferenceTypePolicy policy,
    @Default('') String apiName,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(false) bool alreadyCreated,
  }) = AssociationFieldConfiguration;

  const factory FieldConfiguration.composition({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default('Reference') String type,
    @Default(FieldSubtype.composition) FieldSubtype subtype,
    @Default(<ObjectMetadata>[]) List<ObjectMetadata> targetObjects,
    ObjectMetadata? targetObject,
    @Default(ReferenceTypePolicy.noAction) ReferenceTypePolicy policy,
    @Default('') String apiName,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(false) bool alreadyCreated,
  }) = CompositionFieldConfiguration;

  const factory FieldConfiguration.singleSelect({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default(true) bool restrictToList,
    @Default('Picklist') String type,
    @Default(FieldSubtype.singleSelect) FieldSubtype subtype,
    @Default('') String apiName,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(<Picklist>[]) List<Picklist> picklists,
    @Default(Picklist(id: '', name: 'Create a custom set…', options: [])) Picklist picklist,
    @Default(false) bool alreadyCreated,
  }) = SingleSelectFieldConfiguration;

  const factory FieldConfiguration.multiSelect({
    @Default('') String label,
    @Default('') String description,
    @Default(false) bool required,
    @Default(true) bool restrictToList,
    @Default('Picklist') String type,
    @Default(FieldSubtype.multiSelect) FieldSubtype subtype,
    @Default('') String apiName,
    @Default(<Field, bool>{}) Map<Field, bool> errors,
    @Default(<String, FieldPermission>{}) Map<String, FieldPermission> permissions,
    @Default(<Picklist>[]) List<Picklist> picklists,
    @Default(Picklist(id: '', name: 'Create a custom set…', options: [])) Picklist picklist,
    @Default(false) bool alreadyCreated,
  }) = MultiSelectFieldConfiguration;

  @override
  final String label;
  @override
  final String description;
  @override
  final String type;
  @override
  final FieldSubtype subtype;
  @override
  final bool required;
  @override
  final bool alreadyCreated;
  @override
  final String apiName;

  String get name => subtype.label;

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
    AssociationFieldConfiguration() => Assets.icons.listMagnifyingGlass,
    CompositionFieldConfiguration() => Assets.icons.listMagnifyingGlass,
    SingleSelectFieldConfiguration() => Assets.icons.listCheck,
    MultiSelectFieldConfiguration() => Assets.icons.listChecks,
    DecimalFieldConfiguration() => Assets.icons.numberDecimal,
  };

  Map<String, dynamic> get config => switch (this) {
    PlainTextFieldConfiguration(:final maxLength, :final isLabel) => {
      if (maxLength != null) 'maxLength': maxLength,
      'isLabel': isLabel,
    },
    EmailFieldConfiguration(:final unique) => {'unique': unique},
    PhoneFieldConfiguration() => {},
    UrlFieldConfiguration() => {},
    TextAreaFieldConfiguration(:final maxLength) => {if (maxLength != null) 'maxLength': maxLength},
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
    DateFieldConfiguration() => {},
    DateTimeFieldConfiguration() => {},
    TimeFieldConfiguration() => {},
    BooleanFieldConfiguration(:final defaultValue) => {'defaultValue': defaultValue},
    AssociationFieldConfiguration(:final targetObject, :final policy) => {
      if (targetObject != null) 'target_object': targetObject.apiName,
      'cardinality': 'one_to_many',
      'deletion': 'hard',
      'policy': policy.toJson(),
    },
    CompositionFieldConfiguration(:final targetObject, :final policy) => {
      if (targetObject != null) 'target_object': targetObject.apiName,
      'cardinality': 'one_to_many',
      'deletion': 'hard',
      'policy': policy.toJson(),
    },
    SingleSelectFieldConfiguration(:final restrictToList, :final picklist) => {
      'restrictToList': restrictToList,

      'values': [
        for (int i = 0; i < picklist.options.length; i++)
          {
            'label': picklist.options[i].name,
            'api_name': picklist.options[i].apiValue,
            'is_default': picklist.options[i].isDefault,
          },
      ],
      // else if (picklist.id.isNotEmpty)
      //   'valueSetId': picklist.id,
    },
    MultiSelectFieldConfiguration(:final restrictToList, :final picklist) => {
      'restrictToList': restrictToList,

      'values': [
        for (int i = 0; i < picklist.options.length; i++)
          {
            'label': picklist.options[i].name,
            'api_name': picklist.options[i].apiValue,
            'is_default': picklist.options[i].isDefault,
          },
      ],
      // else if (picklist.id.isNotEmpty)
      //   'valueSetId': picklist.id,
    },
  };

  Map<String, dynamic> toJson({required String targetObjectApiName}) => {
    'targetObjectApiName': targetObjectApiName,
    'label': label,
    'apiName': apiName,
    'type': type,
    'description': description,
    'required': required,
    'subtype': subtype.key,
    'config': config,
  };

  static FieldConfiguration? fromMetadata(FieldMetadata field, {List<ObjectMetadata> allObjects = const []}) =>
      switch (field.subtype) {
        FieldSubtype.plainText => PlainTextFieldConfiguration(
          label: field.label,
          description: field.description,
          maxLength: field.config['maxLength'],
          required: field.required,
          apiName: field.apiName,
          isLabel: field.config['isLabel'] ?? false,
          alreadyCreated: true,
        ),
        FieldSubtype.email => EmailFieldConfiguration(
          label: field.label,
          description: field.description,
          required: field.required,
          apiName: field.apiName,
          unique: field.config['unique'] ?? false,
          alreadyCreated: true,
        ),
        FieldSubtype.phone => PhoneFieldConfiguration(
          label: field.label,
          description: field.description,
          required: field.required,
          apiName: field.apiName,
          alreadyCreated: true,
        ),
        FieldSubtype.url => UrlFieldConfiguration(
          label: field.label,
          description: field.description,
          required: field.required,
          apiName: field.apiName,
          alreadyCreated: true,
        ),
        FieldSubtype.textArea => TextAreaFieldConfiguration(
          label: field.label,
          description: field.description,
          required: field.required,
          apiName: field.apiName,
          maxLength: field.config['maxLength'],
          alreadyCreated: true,
        ),
        FieldSubtype.richText => RichTextFieldConfiguration(
          label: field.label,
          description: field.description,
          required: field.required,
          apiName: field.apiName,
          alreadyCreated: true,
        ),
        FieldSubtype.integer => IntegerFieldConfiguration(
          label: field.label,
          description: field.description,
          required: field.required,
          minValue: field.config['minValue'] ?? 0,
          apiName: field.apiName,
          alreadyCreated: true,
        ),
        FieldSubtype.decimal => DecimalFieldConfiguration(
          label: field.label,
          description: field.description,
          required: field.required,
          apiName: field.apiName,
          alreadyCreated: true,
        ),
        FieldSubtype.boolean => BooleanFieldConfiguration(
          label: field.label,
          description: field.description,
          required: field.required,
          defaultValue: field.config['defaultValue'] ?? false,
          apiName: field.apiName,
          alreadyCreated: true,
        ),
        FieldSubtype.date => DateFieldConfiguration(
          label: field.label,
          description: field.description,
          required: field.required,
          apiName: field.apiName,
          alreadyCreated: true,
        ),
        FieldSubtype.dateTime => DateTimeFieldConfiguration(
          label: field.label,
          description: field.description,
          required: field.required,
          apiName: field.apiName,
          alreadyCreated: true,
        ),
        FieldSubtype.time => TimeFieldConfiguration(
          label: field.label,
          description: field.description,
          required: field.required,
          alreadyCreated: true,
        ),
        FieldSubtype.association => AssociationFieldConfiguration(
          label: field.label,
          description: field.description,
          required: field.required,
          targetObjects: allObjects,
          targetObject: allObjects.firstWhereOrNull((obj) => obj.apiName == field.config['target_object']),
          policy: ReferenceTypePolicy.fromJson(field.config['policy']),
          apiName: field.apiName,
          alreadyCreated: true,
        ),
        FieldSubtype.composition => CompositionFieldConfiguration(
          label: field.label,
          description: field.description,
          required: field.required,
          targetObjects: allObjects,
          targetObject: allObjects.firstWhereOrNull((obj) => obj.apiName == field.config['target_object']),
          policy: ReferenceTypePolicy.fromJson(field.config['policy']),
          apiName: field.apiName,
          alreadyCreated: true,
        ),
        FieldSubtype.singleSelect => SingleSelectFieldConfiguration(
          label: field.label,
          description: field.description,
          required: field.required,
          restrictToList: field.config['restrictToList'] ?? false,
          picklist: Picklist.custom(
            options:
                (field.config['values'] as List<dynamic>?)
                    ?.cast<Map<String, dynamic>>()
                    .map(PicklistOptionDto.fromJson)
                    .map(PicklistOption.fromDto)
                    .toList() ??
                [],
          ),

          apiName: field.apiName,
          alreadyCreated: true,
        ),
        FieldSubtype.multiSelect => MultiSelectFieldConfiguration(
          label: field.label,
          description: field.description,
          required: field.required,
          restrictToList: field.config['restrictToList'] ?? false,
          picklist: Picklist.custom(
            options:
                (field.config['values'] as List<dynamic>?)
                    ?.cast<Map<String, dynamic>>()
                    .map(PicklistOptionDto.fromJson)
                    .map(PicklistOption.fromDto)
                    .toList() ??
                [],
          ),
          apiName: field.apiName,
          alreadyCreated: true,
        ),
        null => null,
      };
}
