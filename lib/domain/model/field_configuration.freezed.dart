// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'field_configuration.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FieldConfiguration {

 String get label; String get description; String get type; FieldSubtype get subtype; bool get required; bool get alreadyCreated; String get apiName; Map<Field, bool> get errors; Map<String, FieldPermission> get permissions;
/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FieldConfigurationCopyWith<FieldConfiguration> get copyWith => _$FieldConfigurationCopyWithImpl<FieldConfiguration>(this as FieldConfiguration, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.required, required) || other.required == required)&&(identical(other.alreadyCreated, alreadyCreated) || other.alreadyCreated == alreadyCreated)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&const DeepCollectionEquality().equals(other.errors, errors)&&const DeepCollectionEquality().equals(other.permissions, permissions));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,type,subtype,required,alreadyCreated,apiName,const DeepCollectionEquality().hash(errors),const DeepCollectionEquality().hash(permissions));

@override
String toString() {
  return 'FieldConfiguration(label: $label, description: $description, type: $type, subtype: $subtype, required: $required, alreadyCreated: $alreadyCreated, apiName: $apiName, errors: $errors, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class $FieldConfigurationCopyWith<$Res>  {
  factory $FieldConfigurationCopyWith(FieldConfiguration value, $Res Function(FieldConfiguration) _then) = _$FieldConfigurationCopyWithImpl;
@useResult
$Res call({
 String label, String description, bool required, String type, FieldSubtype subtype, String apiName, Map<Field, bool> errors, Map<String, FieldPermission> permissions, bool alreadyCreated
});




}
/// @nodoc
class _$FieldConfigurationCopyWithImpl<$Res>
    implements $FieldConfigurationCopyWith<$Res> {
  _$FieldConfigurationCopyWithImpl(this._self, this._then);

  final FieldConfiguration _self;
  final $Res Function(FieldConfiguration) _then;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? apiName = null,Object? errors = null,Object? permissions = null,Object? alreadyCreated = null,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as Map<Field, bool>,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,alreadyCreated: null == alreadyCreated ? _self.alreadyCreated : alreadyCreated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FieldConfiguration].
extension FieldConfigurationPatterns on FieldConfiguration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PlainTextFieldConfiguration value)?  plainText,TResult Function( EmailFieldConfiguration value)?  email,TResult Function( PhoneFieldConfiguration value)?  phone,TResult Function( UrlFieldConfiguration value)?  url,TResult Function( TextAreaFieldConfiguration value)?  textArea,TResult Function( RichTextFieldConfiguration value)?  richText,TResult Function( IntegerFieldConfiguration value)?  integer,TResult Function( DecimalFieldConfiguration value)?  decimal,TResult Function( BooleanFieldConfiguration value)?  boolean,TResult Function( DateFieldConfiguration value)?  date,TResult Function( DateTimeFieldConfiguration value)?  dateTime,TResult Function( TimeFieldConfiguration value)?  time,TResult Function( AssociationFieldConfiguration value)?  association,TResult Function( CompositionFieldConfiguration value)?  composition,TResult Function( SingleSelectFieldConfiguration value)?  singleSelect,TResult Function( MultiSelectFieldConfiguration value)?  multiSelect,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PlainTextFieldConfiguration() when plainText != null:
return plainText(_that);case EmailFieldConfiguration() when email != null:
return email(_that);case PhoneFieldConfiguration() when phone != null:
return phone(_that);case UrlFieldConfiguration() when url != null:
return url(_that);case TextAreaFieldConfiguration() when textArea != null:
return textArea(_that);case RichTextFieldConfiguration() when richText != null:
return richText(_that);case IntegerFieldConfiguration() when integer != null:
return integer(_that);case DecimalFieldConfiguration() when decimal != null:
return decimal(_that);case BooleanFieldConfiguration() when boolean != null:
return boolean(_that);case DateFieldConfiguration() when date != null:
return date(_that);case DateTimeFieldConfiguration() when dateTime != null:
return dateTime(_that);case TimeFieldConfiguration() when time != null:
return time(_that);case AssociationFieldConfiguration() when association != null:
return association(_that);case CompositionFieldConfiguration() when composition != null:
return composition(_that);case SingleSelectFieldConfiguration() when singleSelect != null:
return singleSelect(_that);case MultiSelectFieldConfiguration() when multiSelect != null:
return multiSelect(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PlainTextFieldConfiguration value)  plainText,required TResult Function( EmailFieldConfiguration value)  email,required TResult Function( PhoneFieldConfiguration value)  phone,required TResult Function( UrlFieldConfiguration value)  url,required TResult Function( TextAreaFieldConfiguration value)  textArea,required TResult Function( RichTextFieldConfiguration value)  richText,required TResult Function( IntegerFieldConfiguration value)  integer,required TResult Function( DecimalFieldConfiguration value)  decimal,required TResult Function( BooleanFieldConfiguration value)  boolean,required TResult Function( DateFieldConfiguration value)  date,required TResult Function( DateTimeFieldConfiguration value)  dateTime,required TResult Function( TimeFieldConfiguration value)  time,required TResult Function( AssociationFieldConfiguration value)  association,required TResult Function( CompositionFieldConfiguration value)  composition,required TResult Function( SingleSelectFieldConfiguration value)  singleSelect,required TResult Function( MultiSelectFieldConfiguration value)  multiSelect,}){
final _that = this;
switch (_that) {
case PlainTextFieldConfiguration():
return plainText(_that);case EmailFieldConfiguration():
return email(_that);case PhoneFieldConfiguration():
return phone(_that);case UrlFieldConfiguration():
return url(_that);case TextAreaFieldConfiguration():
return textArea(_that);case RichTextFieldConfiguration():
return richText(_that);case IntegerFieldConfiguration():
return integer(_that);case DecimalFieldConfiguration():
return decimal(_that);case BooleanFieldConfiguration():
return boolean(_that);case DateFieldConfiguration():
return date(_that);case DateTimeFieldConfiguration():
return dateTime(_that);case TimeFieldConfiguration():
return time(_that);case AssociationFieldConfiguration():
return association(_that);case CompositionFieldConfiguration():
return composition(_that);case SingleSelectFieldConfiguration():
return singleSelect(_that);case MultiSelectFieldConfiguration():
return multiSelect(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PlainTextFieldConfiguration value)?  plainText,TResult? Function( EmailFieldConfiguration value)?  email,TResult? Function( PhoneFieldConfiguration value)?  phone,TResult? Function( UrlFieldConfiguration value)?  url,TResult? Function( TextAreaFieldConfiguration value)?  textArea,TResult? Function( RichTextFieldConfiguration value)?  richText,TResult? Function( IntegerFieldConfiguration value)?  integer,TResult? Function( DecimalFieldConfiguration value)?  decimal,TResult? Function( BooleanFieldConfiguration value)?  boolean,TResult? Function( DateFieldConfiguration value)?  date,TResult? Function( DateTimeFieldConfiguration value)?  dateTime,TResult? Function( TimeFieldConfiguration value)?  time,TResult? Function( AssociationFieldConfiguration value)?  association,TResult? Function( CompositionFieldConfiguration value)?  composition,TResult? Function( SingleSelectFieldConfiguration value)?  singleSelect,TResult? Function( MultiSelectFieldConfiguration value)?  multiSelect,}){
final _that = this;
switch (_that) {
case PlainTextFieldConfiguration() when plainText != null:
return plainText(_that);case EmailFieldConfiguration() when email != null:
return email(_that);case PhoneFieldConfiguration() when phone != null:
return phone(_that);case UrlFieldConfiguration() when url != null:
return url(_that);case TextAreaFieldConfiguration() when textArea != null:
return textArea(_that);case RichTextFieldConfiguration() when richText != null:
return richText(_that);case IntegerFieldConfiguration() when integer != null:
return integer(_that);case DecimalFieldConfiguration() when decimal != null:
return decimal(_that);case BooleanFieldConfiguration() when boolean != null:
return boolean(_that);case DateFieldConfiguration() when date != null:
return date(_that);case DateTimeFieldConfiguration() when dateTime != null:
return dateTime(_that);case TimeFieldConfiguration() when time != null:
return time(_that);case AssociationFieldConfiguration() when association != null:
return association(_that);case CompositionFieldConfiguration() when composition != null:
return composition(_that);case SingleSelectFieldConfiguration() when singleSelect != null:
return singleSelect(_that);case MultiSelectFieldConfiguration() when multiSelect != null:
return multiSelect(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  bool isLabel,  int? maxLength,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  plainText,TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  bool unique,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  email,TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated,  String apiName)?  phone,TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  url,TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated,  int? maxLength)?  textArea,TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  richText,TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  int minValue,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  integer,TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  DisplayFormat displayFormat,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  decimal,TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  bool defaultValue,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  boolean,TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  date,TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  dateTime,TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  time,TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  List<ObjectMetadata> targetObjects,  ObjectMetadata? targetObject,  ReferenceTypePolicy policy,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  association,TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  List<ObjectMetadata> targetObjects,  ObjectMetadata? targetObject,  ReferenceTypePolicy policy,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  composition,TResult Function( String label,  String description,  bool required,  bool restrictToList,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  List<Picklist> picklists,  Picklist picklist,  bool alreadyCreated)?  singleSelect,TResult Function( String label,  String description,  bool required,  bool restrictToList,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  List<Picklist> picklists,  Picklist picklist,  bool alreadyCreated)?  multiSelect,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PlainTextFieldConfiguration() when plainText != null:
return plainText(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.isLabel,_that.maxLength,_that.errors,_that.permissions,_that.alreadyCreated);case EmailFieldConfiguration() when email != null:
return email(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.unique,_that.errors,_that.permissions,_that.alreadyCreated);case PhoneFieldConfiguration() when phone != null:
return phone(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.errors,_that.permissions,_that.alreadyCreated,_that.apiName);case UrlFieldConfiguration() when url != null:
return url(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case TextAreaFieldConfiguration() when textArea != null:
return textArea(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated,_that.maxLength);case RichTextFieldConfiguration() when richText != null:
return richText(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case IntegerFieldConfiguration() when integer != null:
return integer(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.minValue,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case DecimalFieldConfiguration() when decimal != null:
return decimal(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.displayFormat,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case BooleanFieldConfiguration() when boolean != null:
return boolean(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.defaultValue,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case DateFieldConfiguration() when date != null:
return date(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case DateTimeFieldConfiguration() when dateTime != null:
return dateTime(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case TimeFieldConfiguration() when time != null:
return time(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case AssociationFieldConfiguration() when association != null:
return association(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.targetObjects,_that.targetObject,_that.policy,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case CompositionFieldConfiguration() when composition != null:
return composition(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.targetObjects,_that.targetObject,_that.policy,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case SingleSelectFieldConfiguration() when singleSelect != null:
return singleSelect(_that.label,_that.description,_that.required,_that.restrictToList,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.picklists,_that.picklist,_that.alreadyCreated);case MultiSelectFieldConfiguration() when multiSelect != null:
return multiSelect(_that.label,_that.description,_that.required,_that.restrictToList,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.picklists,_that.picklist,_that.alreadyCreated);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  bool isLabel,  int? maxLength,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)  plainText,required TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  bool unique,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)  email,required TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated,  String apiName)  phone,required TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)  url,required TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated,  int? maxLength)  textArea,required TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)  richText,required TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  int minValue,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)  integer,required TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  DisplayFormat displayFormat,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)  decimal,required TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  bool defaultValue,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)  boolean,required TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)  date,required TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)  dateTime,required TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)  time,required TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  List<ObjectMetadata> targetObjects,  ObjectMetadata? targetObject,  ReferenceTypePolicy policy,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)  association,required TResult Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  List<ObjectMetadata> targetObjects,  ObjectMetadata? targetObject,  ReferenceTypePolicy policy,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)  composition,required TResult Function( String label,  String description,  bool required,  bool restrictToList,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  List<Picklist> picklists,  Picklist picklist,  bool alreadyCreated)  singleSelect,required TResult Function( String label,  String description,  bool required,  bool restrictToList,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  List<Picklist> picklists,  Picklist picklist,  bool alreadyCreated)  multiSelect,}) {final _that = this;
switch (_that) {
case PlainTextFieldConfiguration():
return plainText(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.isLabel,_that.maxLength,_that.errors,_that.permissions,_that.alreadyCreated);case EmailFieldConfiguration():
return email(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.unique,_that.errors,_that.permissions,_that.alreadyCreated);case PhoneFieldConfiguration():
return phone(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.errors,_that.permissions,_that.alreadyCreated,_that.apiName);case UrlFieldConfiguration():
return url(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case TextAreaFieldConfiguration():
return textArea(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated,_that.maxLength);case RichTextFieldConfiguration():
return richText(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case IntegerFieldConfiguration():
return integer(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.minValue,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case DecimalFieldConfiguration():
return decimal(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.displayFormat,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case BooleanFieldConfiguration():
return boolean(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.defaultValue,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case DateFieldConfiguration():
return date(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case DateTimeFieldConfiguration():
return dateTime(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case TimeFieldConfiguration():
return time(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case AssociationFieldConfiguration():
return association(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.targetObjects,_that.targetObject,_that.policy,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case CompositionFieldConfiguration():
return composition(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.targetObjects,_that.targetObject,_that.policy,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case SingleSelectFieldConfiguration():
return singleSelect(_that.label,_that.description,_that.required,_that.restrictToList,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.picklists,_that.picklist,_that.alreadyCreated);case MultiSelectFieldConfiguration():
return multiSelect(_that.label,_that.description,_that.required,_that.restrictToList,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.picklists,_that.picklist,_that.alreadyCreated);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  bool isLabel,  int? maxLength,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  plainText,TResult? Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  bool unique,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  email,TResult? Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated,  String apiName)?  phone,TResult? Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  url,TResult? Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated,  int? maxLength)?  textArea,TResult? Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  richText,TResult? Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  int minValue,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  integer,TResult? Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  DisplayFormat displayFormat,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  decimal,TResult? Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  bool defaultValue,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  boolean,TResult? Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  date,TResult? Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  dateTime,TResult? Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  time,TResult? Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  List<ObjectMetadata> targetObjects,  ObjectMetadata? targetObject,  ReferenceTypePolicy policy,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  association,TResult? Function( String label,  String description,  bool required,  String type,  FieldSubtype subtype,  List<ObjectMetadata> targetObjects,  ObjectMetadata? targetObject,  ReferenceTypePolicy policy,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  bool alreadyCreated)?  composition,TResult? Function( String label,  String description,  bool required,  bool restrictToList,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  List<Picklist> picklists,  Picklist picklist,  bool alreadyCreated)?  singleSelect,TResult? Function( String label,  String description,  bool required,  bool restrictToList,  String type,  FieldSubtype subtype,  String apiName,  Map<Field, bool> errors,  Map<String, FieldPermission> permissions,  List<Picklist> picklists,  Picklist picklist,  bool alreadyCreated)?  multiSelect,}) {final _that = this;
switch (_that) {
case PlainTextFieldConfiguration() when plainText != null:
return plainText(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.isLabel,_that.maxLength,_that.errors,_that.permissions,_that.alreadyCreated);case EmailFieldConfiguration() when email != null:
return email(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.unique,_that.errors,_that.permissions,_that.alreadyCreated);case PhoneFieldConfiguration() when phone != null:
return phone(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.errors,_that.permissions,_that.alreadyCreated,_that.apiName);case UrlFieldConfiguration() when url != null:
return url(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case TextAreaFieldConfiguration() when textArea != null:
return textArea(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated,_that.maxLength);case RichTextFieldConfiguration() when richText != null:
return richText(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case IntegerFieldConfiguration() when integer != null:
return integer(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.minValue,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case DecimalFieldConfiguration() when decimal != null:
return decimal(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.displayFormat,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case BooleanFieldConfiguration() when boolean != null:
return boolean(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.defaultValue,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case DateFieldConfiguration() when date != null:
return date(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case DateTimeFieldConfiguration() when dateTime != null:
return dateTime(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case TimeFieldConfiguration() when time != null:
return time(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case AssociationFieldConfiguration() when association != null:
return association(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.targetObjects,_that.targetObject,_that.policy,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case CompositionFieldConfiguration() when composition != null:
return composition(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.targetObjects,_that.targetObject,_that.policy,_that.apiName,_that.errors,_that.permissions,_that.alreadyCreated);case SingleSelectFieldConfiguration() when singleSelect != null:
return singleSelect(_that.label,_that.description,_that.required,_that.restrictToList,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.picklists,_that.picklist,_that.alreadyCreated);case MultiSelectFieldConfiguration() when multiSelect != null:
return multiSelect(_that.label,_that.description,_that.required,_that.restrictToList,_that.type,_that.subtype,_that.apiName,_that.errors,_that.permissions,_that.picklists,_that.picklist,_that.alreadyCreated);case _:
  return null;

}
}

}

/// @nodoc


class PlainTextFieldConfiguration extends FieldConfiguration {
  const PlainTextFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, final  String type = 'Text', final  FieldSubtype subtype = FieldSubtype.plainText, final  String apiName = '', this.isLabel = false, this.maxLength, final  Map<Field, bool> errors = const <Field, bool>{}, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}, final  bool alreadyCreated = false}): _errors = errors,_permissions = permissions,super._(label: label, description: description, type: type, subtype: subtype, required: required, alreadyCreated: alreadyCreated, apiName: apiName);
  

@JsonKey() final  bool isLabel;
 final  int? maxLength;
 final  Map<Field, bool> _errors;
@override@JsonKey() Map<Field, bool> get errors {
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errors);
}

 final  Map<String, FieldPermission> _permissions;
@override@JsonKey() Map<String, FieldPermission> get permissions {
  if (_permissions is EqualUnmodifiableMapView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_permissions);
}


/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlainTextFieldConfigurationCopyWith<PlainTextFieldConfiguration> get copyWith => _$PlainTextFieldConfigurationCopyWithImpl<PlainTextFieldConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlainTextFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.isLabel, isLabel) || other.isLabel == isLabel)&&(identical(other.maxLength, maxLength) || other.maxLength == maxLength)&&const DeepCollectionEquality().equals(other._errors, _errors)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.alreadyCreated, alreadyCreated) || other.alreadyCreated == alreadyCreated));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,type,subtype,apiName,isLabel,maxLength,const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_permissions),alreadyCreated);

@override
String toString() {
  return 'FieldConfiguration.plainText(label: $label, description: $description, required: $required, type: $type, subtype: $subtype, apiName: $apiName, isLabel: $isLabel, maxLength: $maxLength, errors: $errors, permissions: $permissions, alreadyCreated: $alreadyCreated)';
}


}

/// @nodoc
abstract mixin class $PlainTextFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $PlainTextFieldConfigurationCopyWith(PlainTextFieldConfiguration value, $Res Function(PlainTextFieldConfiguration) _then) = _$PlainTextFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, String type, FieldSubtype subtype, String apiName, bool isLabel, int? maxLength, Map<Field, bool> errors, Map<String, FieldPermission> permissions, bool alreadyCreated
});




}
/// @nodoc
class _$PlainTextFieldConfigurationCopyWithImpl<$Res>
    implements $PlainTextFieldConfigurationCopyWith<$Res> {
  _$PlainTextFieldConfigurationCopyWithImpl(this._self, this._then);

  final PlainTextFieldConfiguration _self;
  final $Res Function(PlainTextFieldConfiguration) _then;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? apiName = null,Object? isLabel = null,Object? maxLength = freezed,Object? errors = null,Object? permissions = null,Object? alreadyCreated = null,}) {
  return _then(PlainTextFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,isLabel: null == isLabel ? _self.isLabel : isLabel // ignore: cast_nullable_to_non_nullable
as bool,maxLength: freezed == maxLength ? _self.maxLength : maxLength // ignore: cast_nullable_to_non_nullable
as int?,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<Field, bool>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,alreadyCreated: null == alreadyCreated ? _self.alreadyCreated : alreadyCreated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class EmailFieldConfiguration extends FieldConfiguration {
  const EmailFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, final  String type = 'Text', final  FieldSubtype subtype = FieldSubtype.email, final  String apiName = '', this.unique = false, final  Map<Field, bool> errors = const <Field, bool>{}, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}, final  bool alreadyCreated = false}): _errors = errors,_permissions = permissions,super._(label: label, description: description, type: type, subtype: subtype, required: required, alreadyCreated: alreadyCreated, apiName: apiName);
  

@JsonKey() final  bool unique;
 final  Map<Field, bool> _errors;
@override@JsonKey() Map<Field, bool> get errors {
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errors);
}

 final  Map<String, FieldPermission> _permissions;
@override@JsonKey() Map<String, FieldPermission> get permissions {
  if (_permissions is EqualUnmodifiableMapView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_permissions);
}


/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmailFieldConfigurationCopyWith<EmailFieldConfiguration> get copyWith => _$EmailFieldConfigurationCopyWithImpl<EmailFieldConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmailFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.unique, unique) || other.unique == unique)&&const DeepCollectionEquality().equals(other._errors, _errors)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.alreadyCreated, alreadyCreated) || other.alreadyCreated == alreadyCreated));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,type,subtype,apiName,unique,const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_permissions),alreadyCreated);

@override
String toString() {
  return 'FieldConfiguration.email(label: $label, description: $description, required: $required, type: $type, subtype: $subtype, apiName: $apiName, unique: $unique, errors: $errors, permissions: $permissions, alreadyCreated: $alreadyCreated)';
}


}

/// @nodoc
abstract mixin class $EmailFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $EmailFieldConfigurationCopyWith(EmailFieldConfiguration value, $Res Function(EmailFieldConfiguration) _then) = _$EmailFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, String type, FieldSubtype subtype, String apiName, bool unique, Map<Field, bool> errors, Map<String, FieldPermission> permissions, bool alreadyCreated
});




}
/// @nodoc
class _$EmailFieldConfigurationCopyWithImpl<$Res>
    implements $EmailFieldConfigurationCopyWith<$Res> {
  _$EmailFieldConfigurationCopyWithImpl(this._self, this._then);

  final EmailFieldConfiguration _self;
  final $Res Function(EmailFieldConfiguration) _then;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? apiName = null,Object? unique = null,Object? errors = null,Object? permissions = null,Object? alreadyCreated = null,}) {
  return _then(EmailFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,unique: null == unique ? _self.unique : unique // ignore: cast_nullable_to_non_nullable
as bool,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<Field, bool>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,alreadyCreated: null == alreadyCreated ? _self.alreadyCreated : alreadyCreated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class PhoneFieldConfiguration extends FieldConfiguration {
  const PhoneFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, final  String type = 'Text', final  FieldSubtype subtype = FieldSubtype.phone, final  Map<Field, bool> errors = const <Field, bool>{}, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}, final  bool alreadyCreated = false, final  String apiName = ''}): _errors = errors,_permissions = permissions,super._(label: label, description: description, type: type, subtype: subtype, required: required, alreadyCreated: alreadyCreated, apiName: apiName);
  

 final  Map<Field, bool> _errors;
@override@JsonKey() Map<Field, bool> get errors {
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errors);
}

 final  Map<String, FieldPermission> _permissions;
@override@JsonKey() Map<String, FieldPermission> get permissions {
  if (_permissions is EqualUnmodifiableMapView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_permissions);
}


/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhoneFieldConfigurationCopyWith<PhoneFieldConfiguration> get copyWith => _$PhoneFieldConfigurationCopyWithImpl<PhoneFieldConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&const DeepCollectionEquality().equals(other._errors, _errors)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.alreadyCreated, alreadyCreated) || other.alreadyCreated == alreadyCreated)&&(identical(other.apiName, apiName) || other.apiName == apiName));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,type,subtype,const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_permissions),alreadyCreated,apiName);

@override
String toString() {
  return 'FieldConfiguration.phone(label: $label, description: $description, required: $required, type: $type, subtype: $subtype, errors: $errors, permissions: $permissions, alreadyCreated: $alreadyCreated, apiName: $apiName)';
}


}

/// @nodoc
abstract mixin class $PhoneFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $PhoneFieldConfigurationCopyWith(PhoneFieldConfiguration value, $Res Function(PhoneFieldConfiguration) _then) = _$PhoneFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, String type, FieldSubtype subtype, Map<Field, bool> errors, Map<String, FieldPermission> permissions, bool alreadyCreated, String apiName
});




}
/// @nodoc
class _$PhoneFieldConfigurationCopyWithImpl<$Res>
    implements $PhoneFieldConfigurationCopyWith<$Res> {
  _$PhoneFieldConfigurationCopyWithImpl(this._self, this._then);

  final PhoneFieldConfiguration _self;
  final $Res Function(PhoneFieldConfiguration) _then;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? errors = null,Object? permissions = null,Object? alreadyCreated = null,Object? apiName = null,}) {
  return _then(PhoneFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<Field, bool>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,alreadyCreated: null == alreadyCreated ? _self.alreadyCreated : alreadyCreated // ignore: cast_nullable_to_non_nullable
as bool,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UrlFieldConfiguration extends FieldConfiguration {
  const UrlFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, final  String type = 'Text', final  FieldSubtype subtype = FieldSubtype.url, final  String apiName = '', final  Map<Field, bool> errors = const <Field, bool>{}, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}, final  bool alreadyCreated = false}): _errors = errors,_permissions = permissions,super._(label: label, description: description, type: type, subtype: subtype, required: required, alreadyCreated: alreadyCreated, apiName: apiName);
  

 final  Map<Field, bool> _errors;
@override@JsonKey() Map<Field, bool> get errors {
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errors);
}

 final  Map<String, FieldPermission> _permissions;
@override@JsonKey() Map<String, FieldPermission> get permissions {
  if (_permissions is EqualUnmodifiableMapView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_permissions);
}


/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UrlFieldConfigurationCopyWith<UrlFieldConfiguration> get copyWith => _$UrlFieldConfigurationCopyWithImpl<UrlFieldConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UrlFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&const DeepCollectionEquality().equals(other._errors, _errors)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.alreadyCreated, alreadyCreated) || other.alreadyCreated == alreadyCreated));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,type,subtype,apiName,const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_permissions),alreadyCreated);

@override
String toString() {
  return 'FieldConfiguration.url(label: $label, description: $description, required: $required, type: $type, subtype: $subtype, apiName: $apiName, errors: $errors, permissions: $permissions, alreadyCreated: $alreadyCreated)';
}


}

/// @nodoc
abstract mixin class $UrlFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $UrlFieldConfigurationCopyWith(UrlFieldConfiguration value, $Res Function(UrlFieldConfiguration) _then) = _$UrlFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, String type, FieldSubtype subtype, String apiName, Map<Field, bool> errors, Map<String, FieldPermission> permissions, bool alreadyCreated
});




}
/// @nodoc
class _$UrlFieldConfigurationCopyWithImpl<$Res>
    implements $UrlFieldConfigurationCopyWith<$Res> {
  _$UrlFieldConfigurationCopyWithImpl(this._self, this._then);

  final UrlFieldConfiguration _self;
  final $Res Function(UrlFieldConfiguration) _then;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? apiName = null,Object? errors = null,Object? permissions = null,Object? alreadyCreated = null,}) {
  return _then(UrlFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<Field, bool>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,alreadyCreated: null == alreadyCreated ? _self.alreadyCreated : alreadyCreated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class TextAreaFieldConfiguration extends FieldConfiguration {
  const TextAreaFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, final  String type = 'Text', final  FieldSubtype subtype = FieldSubtype.textArea, final  String apiName = '', final  Map<Field, bool> errors = const <Field, bool>{}, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}, final  bool alreadyCreated = false, this.maxLength}): _errors = errors,_permissions = permissions,super._(label: label, description: description, type: type, subtype: subtype, required: required, alreadyCreated: alreadyCreated, apiName: apiName);
  

 final  Map<Field, bool> _errors;
@override@JsonKey() Map<Field, bool> get errors {
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errors);
}

 final  Map<String, FieldPermission> _permissions;
@override@JsonKey() Map<String, FieldPermission> get permissions {
  if (_permissions is EqualUnmodifiableMapView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_permissions);
}

 final  int? maxLength;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TextAreaFieldConfigurationCopyWith<TextAreaFieldConfiguration> get copyWith => _$TextAreaFieldConfigurationCopyWithImpl<TextAreaFieldConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TextAreaFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&const DeepCollectionEquality().equals(other._errors, _errors)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.alreadyCreated, alreadyCreated) || other.alreadyCreated == alreadyCreated)&&(identical(other.maxLength, maxLength) || other.maxLength == maxLength));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,type,subtype,apiName,const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_permissions),alreadyCreated,maxLength);

@override
String toString() {
  return 'FieldConfiguration.textArea(label: $label, description: $description, required: $required, type: $type, subtype: $subtype, apiName: $apiName, errors: $errors, permissions: $permissions, alreadyCreated: $alreadyCreated, maxLength: $maxLength)';
}


}

/// @nodoc
abstract mixin class $TextAreaFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $TextAreaFieldConfigurationCopyWith(TextAreaFieldConfiguration value, $Res Function(TextAreaFieldConfiguration) _then) = _$TextAreaFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, String type, FieldSubtype subtype, String apiName, Map<Field, bool> errors, Map<String, FieldPermission> permissions, bool alreadyCreated, int? maxLength
});




}
/// @nodoc
class _$TextAreaFieldConfigurationCopyWithImpl<$Res>
    implements $TextAreaFieldConfigurationCopyWith<$Res> {
  _$TextAreaFieldConfigurationCopyWithImpl(this._self, this._then);

  final TextAreaFieldConfiguration _self;
  final $Res Function(TextAreaFieldConfiguration) _then;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? apiName = null,Object? errors = null,Object? permissions = null,Object? alreadyCreated = null,Object? maxLength = freezed,}) {
  return _then(TextAreaFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<Field, bool>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,alreadyCreated: null == alreadyCreated ? _self.alreadyCreated : alreadyCreated // ignore: cast_nullable_to_non_nullable
as bool,maxLength: freezed == maxLength ? _self.maxLength : maxLength // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class RichTextFieldConfiguration extends FieldConfiguration {
  const RichTextFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, final  String type = 'Text', final  FieldSubtype subtype = FieldSubtype.richText, final  String apiName = '', final  Map<Field, bool> errors = const <Field, bool>{}, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}, final  bool alreadyCreated = false}): _errors = errors,_permissions = permissions,super._(label: label, description: description, type: type, subtype: subtype, required: required, alreadyCreated: alreadyCreated, apiName: apiName);
  

 final  Map<Field, bool> _errors;
@override@JsonKey() Map<Field, bool> get errors {
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errors);
}

 final  Map<String, FieldPermission> _permissions;
@override@JsonKey() Map<String, FieldPermission> get permissions {
  if (_permissions is EqualUnmodifiableMapView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_permissions);
}


/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RichTextFieldConfigurationCopyWith<RichTextFieldConfiguration> get copyWith => _$RichTextFieldConfigurationCopyWithImpl<RichTextFieldConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RichTextFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&const DeepCollectionEquality().equals(other._errors, _errors)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.alreadyCreated, alreadyCreated) || other.alreadyCreated == alreadyCreated));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,type,subtype,apiName,const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_permissions),alreadyCreated);

@override
String toString() {
  return 'FieldConfiguration.richText(label: $label, description: $description, required: $required, type: $type, subtype: $subtype, apiName: $apiName, errors: $errors, permissions: $permissions, alreadyCreated: $alreadyCreated)';
}


}

/// @nodoc
abstract mixin class $RichTextFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $RichTextFieldConfigurationCopyWith(RichTextFieldConfiguration value, $Res Function(RichTextFieldConfiguration) _then) = _$RichTextFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, String type, FieldSubtype subtype, String apiName, Map<Field, bool> errors, Map<String, FieldPermission> permissions, bool alreadyCreated
});




}
/// @nodoc
class _$RichTextFieldConfigurationCopyWithImpl<$Res>
    implements $RichTextFieldConfigurationCopyWith<$Res> {
  _$RichTextFieldConfigurationCopyWithImpl(this._self, this._then);

  final RichTextFieldConfiguration _self;
  final $Res Function(RichTextFieldConfiguration) _then;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? apiName = null,Object? errors = null,Object? permissions = null,Object? alreadyCreated = null,}) {
  return _then(RichTextFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<Field, bool>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,alreadyCreated: null == alreadyCreated ? _self.alreadyCreated : alreadyCreated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class IntegerFieldConfiguration extends FieldConfiguration {
  const IntegerFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, final  String type = 'Number', final  FieldSubtype subtype = FieldSubtype.integer, this.minValue = 0, final  String apiName = '', final  Map<Field, bool> errors = const <Field, bool>{}, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}, final  bool alreadyCreated = false}): _errors = errors,_permissions = permissions,super._(label: label, description: description, type: type, subtype: subtype, required: required, alreadyCreated: alreadyCreated, apiName: apiName);
  

@JsonKey() final  int minValue;
 final  Map<Field, bool> _errors;
@override@JsonKey() Map<Field, bool> get errors {
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errors);
}

 final  Map<String, FieldPermission> _permissions;
@override@JsonKey() Map<String, FieldPermission> get permissions {
  if (_permissions is EqualUnmodifiableMapView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_permissions);
}


/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IntegerFieldConfigurationCopyWith<IntegerFieldConfiguration> get copyWith => _$IntegerFieldConfigurationCopyWithImpl<IntegerFieldConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IntegerFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.minValue, minValue) || other.minValue == minValue)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&const DeepCollectionEquality().equals(other._errors, _errors)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.alreadyCreated, alreadyCreated) || other.alreadyCreated == alreadyCreated));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,type,subtype,minValue,apiName,const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_permissions),alreadyCreated);

@override
String toString() {
  return 'FieldConfiguration.integer(label: $label, description: $description, required: $required, type: $type, subtype: $subtype, minValue: $minValue, apiName: $apiName, errors: $errors, permissions: $permissions, alreadyCreated: $alreadyCreated)';
}


}

/// @nodoc
abstract mixin class $IntegerFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $IntegerFieldConfigurationCopyWith(IntegerFieldConfiguration value, $Res Function(IntegerFieldConfiguration) _then) = _$IntegerFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, String type, FieldSubtype subtype, int minValue, String apiName, Map<Field, bool> errors, Map<String, FieldPermission> permissions, bool alreadyCreated
});




}
/// @nodoc
class _$IntegerFieldConfigurationCopyWithImpl<$Res>
    implements $IntegerFieldConfigurationCopyWith<$Res> {
  _$IntegerFieldConfigurationCopyWithImpl(this._self, this._then);

  final IntegerFieldConfiguration _self;
  final $Res Function(IntegerFieldConfiguration) _then;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? minValue = null,Object? apiName = null,Object? errors = null,Object? permissions = null,Object? alreadyCreated = null,}) {
  return _then(IntegerFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype,minValue: null == minValue ? _self.minValue : minValue // ignore: cast_nullable_to_non_nullable
as int,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<Field, bool>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,alreadyCreated: null == alreadyCreated ? _self.alreadyCreated : alreadyCreated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class DecimalFieldConfiguration extends FieldConfiguration {
  const DecimalFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, final  String type = 'Number', final  FieldSubtype subtype = FieldSubtype.decimal, this.displayFormat = const DisplayFormat.decimal(), final  String apiName = '', final  Map<Field, bool> errors = const <Field, bool>{}, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}, final  bool alreadyCreated = false}): _errors = errors,_permissions = permissions,super._(label: label, description: description, type: type, subtype: subtype, required: required, alreadyCreated: alreadyCreated, apiName: apiName);
  

@JsonKey() final  DisplayFormat displayFormat;
 final  Map<Field, bool> _errors;
@override@JsonKey() Map<Field, bool> get errors {
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errors);
}

 final  Map<String, FieldPermission> _permissions;
@override@JsonKey() Map<String, FieldPermission> get permissions {
  if (_permissions is EqualUnmodifiableMapView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_permissions);
}


/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DecimalFieldConfigurationCopyWith<DecimalFieldConfiguration> get copyWith => _$DecimalFieldConfigurationCopyWithImpl<DecimalFieldConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DecimalFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.displayFormat, displayFormat) || other.displayFormat == displayFormat)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&const DeepCollectionEquality().equals(other._errors, _errors)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.alreadyCreated, alreadyCreated) || other.alreadyCreated == alreadyCreated));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,type,subtype,displayFormat,apiName,const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_permissions),alreadyCreated);

@override
String toString() {
  return 'FieldConfiguration.decimal(label: $label, description: $description, required: $required, type: $type, subtype: $subtype, displayFormat: $displayFormat, apiName: $apiName, errors: $errors, permissions: $permissions, alreadyCreated: $alreadyCreated)';
}


}

/// @nodoc
abstract mixin class $DecimalFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $DecimalFieldConfigurationCopyWith(DecimalFieldConfiguration value, $Res Function(DecimalFieldConfiguration) _then) = _$DecimalFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, String type, FieldSubtype subtype, DisplayFormat displayFormat, String apiName, Map<Field, bool> errors, Map<String, FieldPermission> permissions, bool alreadyCreated
});


$DisplayFormatCopyWith<$Res> get displayFormat;

}
/// @nodoc
class _$DecimalFieldConfigurationCopyWithImpl<$Res>
    implements $DecimalFieldConfigurationCopyWith<$Res> {
  _$DecimalFieldConfigurationCopyWithImpl(this._self, this._then);

  final DecimalFieldConfiguration _self;
  final $Res Function(DecimalFieldConfiguration) _then;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? displayFormat = null,Object? apiName = null,Object? errors = null,Object? permissions = null,Object? alreadyCreated = null,}) {
  return _then(DecimalFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype,displayFormat: null == displayFormat ? _self.displayFormat : displayFormat // ignore: cast_nullable_to_non_nullable
as DisplayFormat,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<Field, bool>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,alreadyCreated: null == alreadyCreated ? _self.alreadyCreated : alreadyCreated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DisplayFormatCopyWith<$Res> get displayFormat {
  
  return $DisplayFormatCopyWith<$Res>(_self.displayFormat, (value) {
    return _then(_self.copyWith(displayFormat: value));
  });
}
}

/// @nodoc


class BooleanFieldConfiguration extends FieldConfiguration {
  const BooleanFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, final  String type = 'Boolean', final  FieldSubtype subtype = FieldSubtype.boolean, this.defaultValue = false, final  String apiName = '', final  Map<Field, bool> errors = const <Field, bool>{}, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}, final  bool alreadyCreated = false}): _errors = errors,_permissions = permissions,super._(label: label, description: description, type: type, subtype: subtype, required: required, alreadyCreated: alreadyCreated, apiName: apiName);
  

@JsonKey() final  bool defaultValue;
 final  Map<Field, bool> _errors;
@override@JsonKey() Map<Field, bool> get errors {
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errors);
}

 final  Map<String, FieldPermission> _permissions;
@override@JsonKey() Map<String, FieldPermission> get permissions {
  if (_permissions is EqualUnmodifiableMapView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_permissions);
}


/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BooleanFieldConfigurationCopyWith<BooleanFieldConfiguration> get copyWith => _$BooleanFieldConfigurationCopyWithImpl<BooleanFieldConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BooleanFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.defaultValue, defaultValue) || other.defaultValue == defaultValue)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&const DeepCollectionEquality().equals(other._errors, _errors)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.alreadyCreated, alreadyCreated) || other.alreadyCreated == alreadyCreated));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,type,subtype,defaultValue,apiName,const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_permissions),alreadyCreated);

@override
String toString() {
  return 'FieldConfiguration.boolean(label: $label, description: $description, required: $required, type: $type, subtype: $subtype, defaultValue: $defaultValue, apiName: $apiName, errors: $errors, permissions: $permissions, alreadyCreated: $alreadyCreated)';
}


}

/// @nodoc
abstract mixin class $BooleanFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $BooleanFieldConfigurationCopyWith(BooleanFieldConfiguration value, $Res Function(BooleanFieldConfiguration) _then) = _$BooleanFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, String type, FieldSubtype subtype, bool defaultValue, String apiName, Map<Field, bool> errors, Map<String, FieldPermission> permissions, bool alreadyCreated
});




}
/// @nodoc
class _$BooleanFieldConfigurationCopyWithImpl<$Res>
    implements $BooleanFieldConfigurationCopyWith<$Res> {
  _$BooleanFieldConfigurationCopyWithImpl(this._self, this._then);

  final BooleanFieldConfiguration _self;
  final $Res Function(BooleanFieldConfiguration) _then;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? defaultValue = null,Object? apiName = null,Object? errors = null,Object? permissions = null,Object? alreadyCreated = null,}) {
  return _then(BooleanFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype,defaultValue: null == defaultValue ? _self.defaultValue : defaultValue // ignore: cast_nullable_to_non_nullable
as bool,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<Field, bool>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,alreadyCreated: null == alreadyCreated ? _self.alreadyCreated : alreadyCreated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class DateFieldConfiguration extends FieldConfiguration {
  const DateFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, final  String type = 'DateTime', final  FieldSubtype subtype = FieldSubtype.date, final  String apiName = '', final  Map<Field, bool> errors = const <Field, bool>{}, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}, final  bool alreadyCreated = false}): _errors = errors,_permissions = permissions,super._(label: label, description: description, type: type, subtype: subtype, required: required, alreadyCreated: alreadyCreated, apiName: apiName);
  

 final  Map<Field, bool> _errors;
@override@JsonKey() Map<Field, bool> get errors {
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errors);
}

 final  Map<String, FieldPermission> _permissions;
@override@JsonKey() Map<String, FieldPermission> get permissions {
  if (_permissions is EqualUnmodifiableMapView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_permissions);
}


/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DateFieldConfigurationCopyWith<DateFieldConfiguration> get copyWith => _$DateFieldConfigurationCopyWithImpl<DateFieldConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DateFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&const DeepCollectionEquality().equals(other._errors, _errors)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.alreadyCreated, alreadyCreated) || other.alreadyCreated == alreadyCreated));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,type,subtype,apiName,const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_permissions),alreadyCreated);

@override
String toString() {
  return 'FieldConfiguration.date(label: $label, description: $description, required: $required, type: $type, subtype: $subtype, apiName: $apiName, errors: $errors, permissions: $permissions, alreadyCreated: $alreadyCreated)';
}


}

/// @nodoc
abstract mixin class $DateFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $DateFieldConfigurationCopyWith(DateFieldConfiguration value, $Res Function(DateFieldConfiguration) _then) = _$DateFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, String type, FieldSubtype subtype, String apiName, Map<Field, bool> errors, Map<String, FieldPermission> permissions, bool alreadyCreated
});




}
/// @nodoc
class _$DateFieldConfigurationCopyWithImpl<$Res>
    implements $DateFieldConfigurationCopyWith<$Res> {
  _$DateFieldConfigurationCopyWithImpl(this._self, this._then);

  final DateFieldConfiguration _self;
  final $Res Function(DateFieldConfiguration) _then;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? apiName = null,Object? errors = null,Object? permissions = null,Object? alreadyCreated = null,}) {
  return _then(DateFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<Field, bool>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,alreadyCreated: null == alreadyCreated ? _self.alreadyCreated : alreadyCreated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class DateTimeFieldConfiguration extends FieldConfiguration {
  const DateTimeFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, final  String type = 'DateTime', final  FieldSubtype subtype = FieldSubtype.dateTime, final  String apiName = '', final  Map<Field, bool> errors = const <Field, bool>{}, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}, final  bool alreadyCreated = false}): _errors = errors,_permissions = permissions,super._(label: label, description: description, type: type, subtype: subtype, required: required, alreadyCreated: alreadyCreated, apiName: apiName);
  

 final  Map<Field, bool> _errors;
@override@JsonKey() Map<Field, bool> get errors {
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errors);
}

 final  Map<String, FieldPermission> _permissions;
@override@JsonKey() Map<String, FieldPermission> get permissions {
  if (_permissions is EqualUnmodifiableMapView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_permissions);
}


/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DateTimeFieldConfigurationCopyWith<DateTimeFieldConfiguration> get copyWith => _$DateTimeFieldConfigurationCopyWithImpl<DateTimeFieldConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DateTimeFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&const DeepCollectionEquality().equals(other._errors, _errors)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.alreadyCreated, alreadyCreated) || other.alreadyCreated == alreadyCreated));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,type,subtype,apiName,const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_permissions),alreadyCreated);

@override
String toString() {
  return 'FieldConfiguration.dateTime(label: $label, description: $description, required: $required, type: $type, subtype: $subtype, apiName: $apiName, errors: $errors, permissions: $permissions, alreadyCreated: $alreadyCreated)';
}


}

/// @nodoc
abstract mixin class $DateTimeFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $DateTimeFieldConfigurationCopyWith(DateTimeFieldConfiguration value, $Res Function(DateTimeFieldConfiguration) _then) = _$DateTimeFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, String type, FieldSubtype subtype, String apiName, Map<Field, bool> errors, Map<String, FieldPermission> permissions, bool alreadyCreated
});




}
/// @nodoc
class _$DateTimeFieldConfigurationCopyWithImpl<$Res>
    implements $DateTimeFieldConfigurationCopyWith<$Res> {
  _$DateTimeFieldConfigurationCopyWithImpl(this._self, this._then);

  final DateTimeFieldConfiguration _self;
  final $Res Function(DateTimeFieldConfiguration) _then;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? apiName = null,Object? errors = null,Object? permissions = null,Object? alreadyCreated = null,}) {
  return _then(DateTimeFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<Field, bool>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,alreadyCreated: null == alreadyCreated ? _self.alreadyCreated : alreadyCreated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class TimeFieldConfiguration extends FieldConfiguration {
  const TimeFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, final  String type = 'DateTime', final  FieldSubtype subtype = FieldSubtype.time, final  String apiName = '', final  Map<Field, bool> errors = const <Field, bool>{}, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}, final  bool alreadyCreated = false}): _errors = errors,_permissions = permissions,super._(label: label, description: description, type: type, subtype: subtype, required: required, alreadyCreated: alreadyCreated, apiName: apiName);
  

 final  Map<Field, bool> _errors;
@override@JsonKey() Map<Field, bool> get errors {
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errors);
}

 final  Map<String, FieldPermission> _permissions;
@override@JsonKey() Map<String, FieldPermission> get permissions {
  if (_permissions is EqualUnmodifiableMapView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_permissions);
}


/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimeFieldConfigurationCopyWith<TimeFieldConfiguration> get copyWith => _$TimeFieldConfigurationCopyWithImpl<TimeFieldConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimeFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&const DeepCollectionEquality().equals(other._errors, _errors)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.alreadyCreated, alreadyCreated) || other.alreadyCreated == alreadyCreated));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,type,subtype,apiName,const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_permissions),alreadyCreated);

@override
String toString() {
  return 'FieldConfiguration.time(label: $label, description: $description, required: $required, type: $type, subtype: $subtype, apiName: $apiName, errors: $errors, permissions: $permissions, alreadyCreated: $alreadyCreated)';
}


}

/// @nodoc
abstract mixin class $TimeFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $TimeFieldConfigurationCopyWith(TimeFieldConfiguration value, $Res Function(TimeFieldConfiguration) _then) = _$TimeFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, String type, FieldSubtype subtype, String apiName, Map<Field, bool> errors, Map<String, FieldPermission> permissions, bool alreadyCreated
});




}
/// @nodoc
class _$TimeFieldConfigurationCopyWithImpl<$Res>
    implements $TimeFieldConfigurationCopyWith<$Res> {
  _$TimeFieldConfigurationCopyWithImpl(this._self, this._then);

  final TimeFieldConfiguration _self;
  final $Res Function(TimeFieldConfiguration) _then;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? apiName = null,Object? errors = null,Object? permissions = null,Object? alreadyCreated = null,}) {
  return _then(TimeFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<Field, bool>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,alreadyCreated: null == alreadyCreated ? _self.alreadyCreated : alreadyCreated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class AssociationFieldConfiguration extends FieldConfiguration {
  const AssociationFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, final  String type = 'Reference', final  FieldSubtype subtype = FieldSubtype.association, final  List<ObjectMetadata> targetObjects = const <ObjectMetadata>[], this.targetObject, this.policy = ReferenceTypePolicy.noAction, final  String apiName = '', final  Map<Field, bool> errors = const <Field, bool>{}, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}, final  bool alreadyCreated = false}): _targetObjects = targetObjects,_errors = errors,_permissions = permissions,super._(label: label, description: description, type: type, subtype: subtype, required: required, alreadyCreated: alreadyCreated, apiName: apiName);
  

 final  List<ObjectMetadata> _targetObjects;
@JsonKey() List<ObjectMetadata> get targetObjects {
  if (_targetObjects is EqualUnmodifiableListView) return _targetObjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_targetObjects);
}

 final  ObjectMetadata? targetObject;
@JsonKey() final  ReferenceTypePolicy policy;
 final  Map<Field, bool> _errors;
@override@JsonKey() Map<Field, bool> get errors {
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errors);
}

 final  Map<String, FieldPermission> _permissions;
@override@JsonKey() Map<String, FieldPermission> get permissions {
  if (_permissions is EqualUnmodifiableMapView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_permissions);
}


/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssociationFieldConfigurationCopyWith<AssociationFieldConfiguration> get copyWith => _$AssociationFieldConfigurationCopyWithImpl<AssociationFieldConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssociationFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&const DeepCollectionEquality().equals(other._targetObjects, _targetObjects)&&(identical(other.targetObject, targetObject) || other.targetObject == targetObject)&&(identical(other.policy, policy) || other.policy == policy)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&const DeepCollectionEquality().equals(other._errors, _errors)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.alreadyCreated, alreadyCreated) || other.alreadyCreated == alreadyCreated));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,type,subtype,const DeepCollectionEquality().hash(_targetObjects),targetObject,policy,apiName,const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_permissions),alreadyCreated);

@override
String toString() {
  return 'FieldConfiguration.association(label: $label, description: $description, required: $required, type: $type, subtype: $subtype, targetObjects: $targetObjects, targetObject: $targetObject, policy: $policy, apiName: $apiName, errors: $errors, permissions: $permissions, alreadyCreated: $alreadyCreated)';
}


}

/// @nodoc
abstract mixin class $AssociationFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $AssociationFieldConfigurationCopyWith(AssociationFieldConfiguration value, $Res Function(AssociationFieldConfiguration) _then) = _$AssociationFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, String type, FieldSubtype subtype, List<ObjectMetadata> targetObjects, ObjectMetadata? targetObject, ReferenceTypePolicy policy, String apiName, Map<Field, bool> errors, Map<String, FieldPermission> permissions, bool alreadyCreated
});


$ObjectMetadataCopyWith<$Res>? get targetObject;

}
/// @nodoc
class _$AssociationFieldConfigurationCopyWithImpl<$Res>
    implements $AssociationFieldConfigurationCopyWith<$Res> {
  _$AssociationFieldConfigurationCopyWithImpl(this._self, this._then);

  final AssociationFieldConfiguration _self;
  final $Res Function(AssociationFieldConfiguration) _then;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? targetObjects = null,Object? targetObject = freezed,Object? policy = null,Object? apiName = null,Object? errors = null,Object? permissions = null,Object? alreadyCreated = null,}) {
  return _then(AssociationFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype,targetObjects: null == targetObjects ? _self._targetObjects : targetObjects // ignore: cast_nullable_to_non_nullable
as List<ObjectMetadata>,targetObject: freezed == targetObject ? _self.targetObject : targetObject // ignore: cast_nullable_to_non_nullable
as ObjectMetadata?,policy: null == policy ? _self.policy : policy // ignore: cast_nullable_to_non_nullable
as ReferenceTypePolicy,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<Field, bool>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,alreadyCreated: null == alreadyCreated ? _self.alreadyCreated : alreadyCreated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ObjectMetadataCopyWith<$Res>? get targetObject {
    if (_self.targetObject == null) {
    return null;
  }

  return $ObjectMetadataCopyWith<$Res>(_self.targetObject!, (value) {
    return _then(_self.copyWith(targetObject: value));
  });
}
}

/// @nodoc


class CompositionFieldConfiguration extends FieldConfiguration {
  const CompositionFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, final  String type = 'Reference', final  FieldSubtype subtype = FieldSubtype.composition, final  List<ObjectMetadata> targetObjects = const <ObjectMetadata>[], this.targetObject, this.policy = ReferenceTypePolicy.noAction, final  String apiName = '', final  Map<Field, bool> errors = const <Field, bool>{}, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}, final  bool alreadyCreated = false}): _targetObjects = targetObjects,_errors = errors,_permissions = permissions,super._(label: label, description: description, type: type, subtype: subtype, required: required, alreadyCreated: alreadyCreated, apiName: apiName);
  

 final  List<ObjectMetadata> _targetObjects;
@JsonKey() List<ObjectMetadata> get targetObjects {
  if (_targetObjects is EqualUnmodifiableListView) return _targetObjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_targetObjects);
}

 final  ObjectMetadata? targetObject;
@JsonKey() final  ReferenceTypePolicy policy;
 final  Map<Field, bool> _errors;
@override@JsonKey() Map<Field, bool> get errors {
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errors);
}

 final  Map<String, FieldPermission> _permissions;
@override@JsonKey() Map<String, FieldPermission> get permissions {
  if (_permissions is EqualUnmodifiableMapView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_permissions);
}


/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompositionFieldConfigurationCopyWith<CompositionFieldConfiguration> get copyWith => _$CompositionFieldConfigurationCopyWithImpl<CompositionFieldConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompositionFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&const DeepCollectionEquality().equals(other._targetObjects, _targetObjects)&&(identical(other.targetObject, targetObject) || other.targetObject == targetObject)&&(identical(other.policy, policy) || other.policy == policy)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&const DeepCollectionEquality().equals(other._errors, _errors)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.alreadyCreated, alreadyCreated) || other.alreadyCreated == alreadyCreated));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,type,subtype,const DeepCollectionEquality().hash(_targetObjects),targetObject,policy,apiName,const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_permissions),alreadyCreated);

@override
String toString() {
  return 'FieldConfiguration.composition(label: $label, description: $description, required: $required, type: $type, subtype: $subtype, targetObjects: $targetObjects, targetObject: $targetObject, policy: $policy, apiName: $apiName, errors: $errors, permissions: $permissions, alreadyCreated: $alreadyCreated)';
}


}

/// @nodoc
abstract mixin class $CompositionFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $CompositionFieldConfigurationCopyWith(CompositionFieldConfiguration value, $Res Function(CompositionFieldConfiguration) _then) = _$CompositionFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, String type, FieldSubtype subtype, List<ObjectMetadata> targetObjects, ObjectMetadata? targetObject, ReferenceTypePolicy policy, String apiName, Map<Field, bool> errors, Map<String, FieldPermission> permissions, bool alreadyCreated
});


$ObjectMetadataCopyWith<$Res>? get targetObject;

}
/// @nodoc
class _$CompositionFieldConfigurationCopyWithImpl<$Res>
    implements $CompositionFieldConfigurationCopyWith<$Res> {
  _$CompositionFieldConfigurationCopyWithImpl(this._self, this._then);

  final CompositionFieldConfiguration _self;
  final $Res Function(CompositionFieldConfiguration) _then;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? targetObjects = null,Object? targetObject = freezed,Object? policy = null,Object? apiName = null,Object? errors = null,Object? permissions = null,Object? alreadyCreated = null,}) {
  return _then(CompositionFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype,targetObjects: null == targetObjects ? _self._targetObjects : targetObjects // ignore: cast_nullable_to_non_nullable
as List<ObjectMetadata>,targetObject: freezed == targetObject ? _self.targetObject : targetObject // ignore: cast_nullable_to_non_nullable
as ObjectMetadata?,policy: null == policy ? _self.policy : policy // ignore: cast_nullable_to_non_nullable
as ReferenceTypePolicy,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<Field, bool>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,alreadyCreated: null == alreadyCreated ? _self.alreadyCreated : alreadyCreated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ObjectMetadataCopyWith<$Res>? get targetObject {
    if (_self.targetObject == null) {
    return null;
  }

  return $ObjectMetadataCopyWith<$Res>(_self.targetObject!, (value) {
    return _then(_self.copyWith(targetObject: value));
  });
}
}

/// @nodoc


class SingleSelectFieldConfiguration extends FieldConfiguration {
  const SingleSelectFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, this.restrictToList = true, final  String type = 'Picklist', final  FieldSubtype subtype = FieldSubtype.singleSelect, final  String apiName = '', final  Map<Field, bool> errors = const <Field, bool>{}, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}, final  List<Picklist> picklists = const <Picklist>[], this.picklist = const Picklist(id: '', name: 'Create a custom set…', options: []), final  bool alreadyCreated = false}): _errors = errors,_permissions = permissions,_picklists = picklists,super._(label: label, description: description, type: type, subtype: subtype, required: required, alreadyCreated: alreadyCreated, apiName: apiName);
  

@JsonKey() final  bool restrictToList;
 final  Map<Field, bool> _errors;
@override@JsonKey() Map<Field, bool> get errors {
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errors);
}

 final  Map<String, FieldPermission> _permissions;
@override@JsonKey() Map<String, FieldPermission> get permissions {
  if (_permissions is EqualUnmodifiableMapView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_permissions);
}

 final  List<Picklist> _picklists;
@JsonKey() List<Picklist> get picklists {
  if (_picklists is EqualUnmodifiableListView) return _picklists;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_picklists);
}

@JsonKey() final  Picklist picklist;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SingleSelectFieldConfigurationCopyWith<SingleSelectFieldConfiguration> get copyWith => _$SingleSelectFieldConfigurationCopyWithImpl<SingleSelectFieldConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SingleSelectFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.restrictToList, restrictToList) || other.restrictToList == restrictToList)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&const DeepCollectionEquality().equals(other._errors, _errors)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&const DeepCollectionEquality().equals(other._picklists, _picklists)&&(identical(other.picklist, picklist) || other.picklist == picklist)&&(identical(other.alreadyCreated, alreadyCreated) || other.alreadyCreated == alreadyCreated));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,restrictToList,type,subtype,apiName,const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_permissions),const DeepCollectionEquality().hash(_picklists),picklist,alreadyCreated);

@override
String toString() {
  return 'FieldConfiguration.singleSelect(label: $label, description: $description, required: $required, restrictToList: $restrictToList, type: $type, subtype: $subtype, apiName: $apiName, errors: $errors, permissions: $permissions, picklists: $picklists, picklist: $picklist, alreadyCreated: $alreadyCreated)';
}


}

/// @nodoc
abstract mixin class $SingleSelectFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $SingleSelectFieldConfigurationCopyWith(SingleSelectFieldConfiguration value, $Res Function(SingleSelectFieldConfiguration) _then) = _$SingleSelectFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, bool restrictToList, String type, FieldSubtype subtype, String apiName, Map<Field, bool> errors, Map<String, FieldPermission> permissions, List<Picklist> picklists, Picklist picklist, bool alreadyCreated
});


$PicklistCopyWith<$Res> get picklist;

}
/// @nodoc
class _$SingleSelectFieldConfigurationCopyWithImpl<$Res>
    implements $SingleSelectFieldConfigurationCopyWith<$Res> {
  _$SingleSelectFieldConfigurationCopyWithImpl(this._self, this._then);

  final SingleSelectFieldConfiguration _self;
  final $Res Function(SingleSelectFieldConfiguration) _then;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? restrictToList = null,Object? type = null,Object? subtype = null,Object? apiName = null,Object? errors = null,Object? permissions = null,Object? picklists = null,Object? picklist = null,Object? alreadyCreated = null,}) {
  return _then(SingleSelectFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,restrictToList: null == restrictToList ? _self.restrictToList : restrictToList // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<Field, bool>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,picklists: null == picklists ? _self._picklists : picklists // ignore: cast_nullable_to_non_nullable
as List<Picklist>,picklist: null == picklist ? _self.picklist : picklist // ignore: cast_nullable_to_non_nullable
as Picklist,alreadyCreated: null == alreadyCreated ? _self.alreadyCreated : alreadyCreated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PicklistCopyWith<$Res> get picklist {
  
  return $PicklistCopyWith<$Res>(_self.picklist, (value) {
    return _then(_self.copyWith(picklist: value));
  });
}
}

/// @nodoc


class MultiSelectFieldConfiguration extends FieldConfiguration {
  const MultiSelectFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, this.restrictToList = true, final  String type = 'Picklist', final  FieldSubtype subtype = FieldSubtype.multiSelect, final  String apiName = '', final  Map<Field, bool> errors = const <Field, bool>{}, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}, final  List<Picklist> picklists = const <Picklist>[], this.picklist = const Picklist(id: '', name: 'Create a custom set…', options: []), final  bool alreadyCreated = false}): _errors = errors,_permissions = permissions,_picklists = picklists,super._(label: label, description: description, type: type, subtype: subtype, required: required, alreadyCreated: alreadyCreated, apiName: apiName);
  

@JsonKey() final  bool restrictToList;
 final  Map<Field, bool> _errors;
@override@JsonKey() Map<Field, bool> get errors {
  if (_errors is EqualUnmodifiableMapView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errors);
}

 final  Map<String, FieldPermission> _permissions;
@override@JsonKey() Map<String, FieldPermission> get permissions {
  if (_permissions is EqualUnmodifiableMapView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_permissions);
}

 final  List<Picklist> _picklists;
@JsonKey() List<Picklist> get picklists {
  if (_picklists is EqualUnmodifiableListView) return _picklists;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_picklists);
}

@JsonKey() final  Picklist picklist;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MultiSelectFieldConfigurationCopyWith<MultiSelectFieldConfiguration> get copyWith => _$MultiSelectFieldConfigurationCopyWithImpl<MultiSelectFieldConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MultiSelectFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.restrictToList, restrictToList) || other.restrictToList == restrictToList)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&const DeepCollectionEquality().equals(other._errors, _errors)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&const DeepCollectionEquality().equals(other._picklists, _picklists)&&(identical(other.picklist, picklist) || other.picklist == picklist)&&(identical(other.alreadyCreated, alreadyCreated) || other.alreadyCreated == alreadyCreated));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,restrictToList,type,subtype,apiName,const DeepCollectionEquality().hash(_errors),const DeepCollectionEquality().hash(_permissions),const DeepCollectionEquality().hash(_picklists),picklist,alreadyCreated);

@override
String toString() {
  return 'FieldConfiguration.multiSelect(label: $label, description: $description, required: $required, restrictToList: $restrictToList, type: $type, subtype: $subtype, apiName: $apiName, errors: $errors, permissions: $permissions, picklists: $picklists, picklist: $picklist, alreadyCreated: $alreadyCreated)';
}


}

/// @nodoc
abstract mixin class $MultiSelectFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $MultiSelectFieldConfigurationCopyWith(MultiSelectFieldConfiguration value, $Res Function(MultiSelectFieldConfiguration) _then) = _$MultiSelectFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, bool restrictToList, String type, FieldSubtype subtype, String apiName, Map<Field, bool> errors, Map<String, FieldPermission> permissions, List<Picklist> picklists, Picklist picklist, bool alreadyCreated
});


$PicklistCopyWith<$Res> get picklist;

}
/// @nodoc
class _$MultiSelectFieldConfigurationCopyWithImpl<$Res>
    implements $MultiSelectFieldConfigurationCopyWith<$Res> {
  _$MultiSelectFieldConfigurationCopyWithImpl(this._self, this._then);

  final MultiSelectFieldConfiguration _self;
  final $Res Function(MultiSelectFieldConfiguration) _then;

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? restrictToList = null,Object? type = null,Object? subtype = null,Object? apiName = null,Object? errors = null,Object? permissions = null,Object? picklists = null,Object? picklist = null,Object? alreadyCreated = null,}) {
  return _then(MultiSelectFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,restrictToList: null == restrictToList ? _self.restrictToList : restrictToList // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as Map<Field, bool>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,picklists: null == picklists ? _self._picklists : picklists // ignore: cast_nullable_to_non_nullable
as List<Picklist>,picklist: null == picklist ? _self.picklist : picklist // ignore: cast_nullable_to_non_nullable
as Picklist,alreadyCreated: null == alreadyCreated ? _self.alreadyCreated : alreadyCreated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PicklistCopyWith<$Res> get picklist {
  
  return $PicklistCopyWith<$Res>(_self.picklist, (value) {
    return _then(_self.copyWith(picklist: value));
  });
}
}

// dart format on
