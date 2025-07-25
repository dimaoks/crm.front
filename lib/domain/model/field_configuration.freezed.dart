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

 String get label; String get description; String get type; String get subtype; bool get required; Map<String, FieldPermission> get permissions;
/// Create a copy of FieldConfiguration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FieldConfigurationCopyWith<FieldConfiguration> get copyWith => _$FieldConfigurationCopyWithImpl<FieldConfiguration>(this as FieldConfiguration, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.required, required) || other.required == required)&&const DeepCollectionEquality().equals(other.permissions, permissions));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,type,subtype,required,const DeepCollectionEquality().hash(permissions));

@override
String toString() {
  return 'FieldConfiguration(label: $label, description: $description, type: $type, subtype: $subtype, required: $required, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class $FieldConfigurationCopyWith<$Res>  {
  factory $FieldConfigurationCopyWith(FieldConfiguration value, $Res Function(FieldConfiguration) _then) = _$FieldConfigurationCopyWithImpl;
@useResult
$Res call({
 String label, String description, bool required, String type, String subtype, Map<String, FieldPermission> permissions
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
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? permissions = null,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as String,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PlainTextFieldConfiguration value)?  plainText,TResult Function( EmailFieldConfiguration value)?  email,TResult Function( PhoneFieldConfiguration value)?  phone,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PlainTextFieldConfiguration() when plainText != null:
return plainText(_that);case EmailFieldConfiguration() when email != null:
return email(_that);case PhoneFieldConfiguration() when phone != null:
return phone(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PlainTextFieldConfiguration value)  plainText,required TResult Function( EmailFieldConfiguration value)  email,required TResult Function( PhoneFieldConfiguration value)  phone,}){
final _that = this;
switch (_that) {
case PlainTextFieldConfiguration():
return plainText(_that);case EmailFieldConfiguration():
return email(_that);case PhoneFieldConfiguration():
return phone(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PlainTextFieldConfiguration value)?  plainText,TResult? Function( EmailFieldConfiguration value)?  email,TResult? Function( PhoneFieldConfiguration value)?  phone,}){
final _that = this;
switch (_that) {
case PlainTextFieldConfiguration() when plainText != null:
return plainText(_that);case EmailFieldConfiguration() when email != null:
return email(_that);case PhoneFieldConfiguration() when phone != null:
return phone(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String label,  String description,  bool required,  String type,  String subtype,  int maxLength,  Map<String, FieldPermission> permissions)?  plainText,TResult Function( String label,  String description,  bool required,  String type,  String subtype,  bool unique,  Map<String, FieldPermission> permissions)?  email,TResult Function( String label,  String description,  bool required,  String type,  String subtype,  Map<String, FieldPermission> permissions)?  phone,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PlainTextFieldConfiguration() when plainText != null:
return plainText(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.maxLength,_that.permissions);case EmailFieldConfiguration() when email != null:
return email(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.unique,_that.permissions);case PhoneFieldConfiguration() when phone != null:
return phone(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.permissions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String label,  String description,  bool required,  String type,  String subtype,  int maxLength,  Map<String, FieldPermission> permissions)  plainText,required TResult Function( String label,  String description,  bool required,  String type,  String subtype,  bool unique,  Map<String, FieldPermission> permissions)  email,required TResult Function( String label,  String description,  bool required,  String type,  String subtype,  Map<String, FieldPermission> permissions)  phone,}) {final _that = this;
switch (_that) {
case PlainTextFieldConfiguration():
return plainText(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.maxLength,_that.permissions);case EmailFieldConfiguration():
return email(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.unique,_that.permissions);case PhoneFieldConfiguration():
return phone(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.permissions);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String label,  String description,  bool required,  String type,  String subtype,  int maxLength,  Map<String, FieldPermission> permissions)?  plainText,TResult? Function( String label,  String description,  bool required,  String type,  String subtype,  bool unique,  Map<String, FieldPermission> permissions)?  email,TResult? Function( String label,  String description,  bool required,  String type,  String subtype,  Map<String, FieldPermission> permissions)?  phone,}) {final _that = this;
switch (_that) {
case PlainTextFieldConfiguration() when plainText != null:
return plainText(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.maxLength,_that.permissions);case EmailFieldConfiguration() when email != null:
return email(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.unique,_that.permissions);case PhoneFieldConfiguration() when phone != null:
return phone(_that.label,_that.description,_that.required,_that.type,_that.subtype,_that.permissions);case _:
  return null;

}
}

}

/// @nodoc


class PlainTextFieldConfiguration extends FieldConfiguration {
  const PlainTextFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, final  String type = 'Text', final  String subtype = 'PlainText', this.maxLength = 10, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}}): _permissions = permissions,super._(label: label, description: description, type: type, subtype: subtype, required: required);
  

@JsonKey() final  int maxLength;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlainTextFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.maxLength, maxLength) || other.maxLength == maxLength)&&const DeepCollectionEquality().equals(other._permissions, _permissions));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,type,subtype,maxLength,const DeepCollectionEquality().hash(_permissions));

@override
String toString() {
  return 'FieldConfiguration.plainText(label: $label, description: $description, required: $required, type: $type, subtype: $subtype, maxLength: $maxLength, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class $PlainTextFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $PlainTextFieldConfigurationCopyWith(PlainTextFieldConfiguration value, $Res Function(PlainTextFieldConfiguration) _then) = _$PlainTextFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, String type, String subtype, int maxLength, Map<String, FieldPermission> permissions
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
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? maxLength = null,Object? permissions = null,}) {
  return _then(PlainTextFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as String,maxLength: null == maxLength ? _self.maxLength : maxLength // ignore: cast_nullable_to_non_nullable
as int,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,
  ));
}


}

/// @nodoc


class EmailFieldConfiguration extends FieldConfiguration {
  const EmailFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, final  String type = 'Text', final  String subtype = 'Email', this.unique = true, final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}}): _permissions = permissions,super._(label: label, description: description, type: type, subtype: subtype, required: required);
  

@JsonKey() final  bool unique;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmailFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.unique, unique) || other.unique == unique)&&const DeepCollectionEquality().equals(other._permissions, _permissions));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,type,subtype,unique,const DeepCollectionEquality().hash(_permissions));

@override
String toString() {
  return 'FieldConfiguration.email(label: $label, description: $description, required: $required, type: $type, subtype: $subtype, unique: $unique, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class $EmailFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $EmailFieldConfigurationCopyWith(EmailFieldConfiguration value, $Res Function(EmailFieldConfiguration) _then) = _$EmailFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, String type, String subtype, bool unique, Map<String, FieldPermission> permissions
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
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? unique = null,Object? permissions = null,}) {
  return _then(EmailFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as String,unique: null == unique ? _self.unique : unique // ignore: cast_nullable_to_non_nullable
as bool,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,
  ));
}


}

/// @nodoc


class PhoneFieldConfiguration extends FieldConfiguration {
  const PhoneFieldConfiguration({final  String label = '', final  String description = '', final  bool required = false, final  String type = 'Text', final  String subtype = 'Phone', final  Map<String, FieldPermission> permissions = const <String, FieldPermission>{}}): _permissions = permissions,super._(label: label, description: description, type: type, subtype: subtype, required: required);
  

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneFieldConfiguration&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&const DeepCollectionEquality().equals(other._permissions, _permissions));
}


@override
int get hashCode => Object.hash(runtimeType,label,description,required,type,subtype,const DeepCollectionEquality().hash(_permissions));

@override
String toString() {
  return 'FieldConfiguration.phone(label: $label, description: $description, required: $required, type: $type, subtype: $subtype, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class $PhoneFieldConfigurationCopyWith<$Res> implements $FieldConfigurationCopyWith<$Res> {
  factory $PhoneFieldConfigurationCopyWith(PhoneFieldConfiguration value, $Res Function(PhoneFieldConfiguration) _then) = _$PhoneFieldConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String label, String description, bool required, String type, String subtype, Map<String, FieldPermission> permissions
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
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? description = null,Object? required = null,Object? type = null,Object? subtype = null,Object? permissions = null,}) {
  return _then(PhoneFieldConfiguration(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as String,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Map<String, FieldPermission>,
  ));
}


}

// dart format on
