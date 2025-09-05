// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'field_metadata_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FieldMetadataDto {

 String get label; String get apiName; String get type; String get subtype; bool? get required; Map<String, dynamic>? get config; List<FieldPermissionDto>? get permissions; String? get description;
/// Create a copy of FieldMetadataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FieldMetadataDtoCopyWith<FieldMetadataDto> get copyWith => _$FieldMetadataDtoCopyWithImpl<FieldMetadataDto>(this as FieldMetadataDto, _$identity);

  /// Serializes this FieldMetadataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FieldMetadataDto&&(identical(other.label, label) || other.label == label)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.required, required) || other.required == required)&&const DeepCollectionEquality().equals(other.config, config)&&const DeepCollectionEquality().equals(other.permissions, permissions)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,apiName,type,subtype,required,const DeepCollectionEquality().hash(config),const DeepCollectionEquality().hash(permissions),description);

@override
String toString() {
  return 'FieldMetadataDto(label: $label, apiName: $apiName, type: $type, subtype: $subtype, required: $required, config: $config, permissions: $permissions, description: $description)';
}


}

/// @nodoc
abstract mixin class $FieldMetadataDtoCopyWith<$Res>  {
  factory $FieldMetadataDtoCopyWith(FieldMetadataDto value, $Res Function(FieldMetadataDto) _then) = _$FieldMetadataDtoCopyWithImpl;
@useResult
$Res call({
 String label, String apiName, String type, String subtype, bool? required, Map<String, dynamic>? config, List<FieldPermissionDto>? permissions, String? description
});




}
/// @nodoc
class _$FieldMetadataDtoCopyWithImpl<$Res>
    implements $FieldMetadataDtoCopyWith<$Res> {
  _$FieldMetadataDtoCopyWithImpl(this._self, this._then);

  final FieldMetadataDto _self;
  final $Res Function(FieldMetadataDto) _then;

/// Create a copy of FieldMetadataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? apiName = null,Object? type = null,Object? subtype = null,Object? required = freezed,Object? config = freezed,Object? permissions = freezed,Object? description = freezed,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as String,required: freezed == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool?,config: freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,permissions: freezed == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<FieldPermissionDto>?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FieldMetadataDto].
extension FieldMetadataDtoPatterns on FieldMetadataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FieldMetadataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FieldMetadataDto() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FieldMetadataDto value)  $default,){
final _that = this;
switch (_that) {
case _FieldMetadataDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FieldMetadataDto value)?  $default,){
final _that = this;
switch (_that) {
case _FieldMetadataDto() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String apiName,  String type,  String subtype,  bool? required,  Map<String, dynamic>? config,  List<FieldPermissionDto>? permissions,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FieldMetadataDto() when $default != null:
return $default(_that.label,_that.apiName,_that.type,_that.subtype,_that.required,_that.config,_that.permissions,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String apiName,  String type,  String subtype,  bool? required,  Map<String, dynamic>? config,  List<FieldPermissionDto>? permissions,  String? description)  $default,) {final _that = this;
switch (_that) {
case _FieldMetadataDto():
return $default(_that.label,_that.apiName,_that.type,_that.subtype,_that.required,_that.config,_that.permissions,_that.description);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String apiName,  String type,  String subtype,  bool? required,  Map<String, dynamic>? config,  List<FieldPermissionDto>? permissions,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _FieldMetadataDto() when $default != null:
return $default(_that.label,_that.apiName,_that.type,_that.subtype,_that.required,_that.config,_that.permissions,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FieldMetadataDto implements FieldMetadataDto {
  const _FieldMetadataDto({required this.label, required this.apiName, required this.type, required this.subtype, required this.required, required final  Map<String, dynamic>? config, required final  List<FieldPermissionDto>? permissions, this.description}): _config = config,_permissions = permissions;
  factory _FieldMetadataDto.fromJson(Map<String, dynamic> json) => _$FieldMetadataDtoFromJson(json);

@override final  String label;
@override final  String apiName;
@override final  String type;
@override final  String subtype;
@override final  bool? required;
 final  Map<String, dynamic>? _config;
@override Map<String, dynamic>? get config {
  final value = _config;
  if (value == null) return null;
  if (_config is EqualUnmodifiableMapView) return _config;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  List<FieldPermissionDto>? _permissions;
@override List<FieldPermissionDto>? get permissions {
  final value = _permissions;
  if (value == null) return null;
  if (_permissions is EqualUnmodifiableListView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? description;

/// Create a copy of FieldMetadataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FieldMetadataDtoCopyWith<_FieldMetadataDto> get copyWith => __$FieldMetadataDtoCopyWithImpl<_FieldMetadataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FieldMetadataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FieldMetadataDto&&(identical(other.label, label) || other.label == label)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.required, required) || other.required == required)&&const DeepCollectionEquality().equals(other._config, _config)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,apiName,type,subtype,required,const DeepCollectionEquality().hash(_config),const DeepCollectionEquality().hash(_permissions),description);

@override
String toString() {
  return 'FieldMetadataDto(label: $label, apiName: $apiName, type: $type, subtype: $subtype, required: $required, config: $config, permissions: $permissions, description: $description)';
}


}

/// @nodoc
abstract mixin class _$FieldMetadataDtoCopyWith<$Res> implements $FieldMetadataDtoCopyWith<$Res> {
  factory _$FieldMetadataDtoCopyWith(_FieldMetadataDto value, $Res Function(_FieldMetadataDto) _then) = __$FieldMetadataDtoCopyWithImpl;
@override @useResult
$Res call({
 String label, String apiName, String type, String subtype, bool? required, Map<String, dynamic>? config, List<FieldPermissionDto>? permissions, String? description
});




}
/// @nodoc
class __$FieldMetadataDtoCopyWithImpl<$Res>
    implements _$FieldMetadataDtoCopyWith<$Res> {
  __$FieldMetadataDtoCopyWithImpl(this._self, this._then);

  final _FieldMetadataDto _self;
  final $Res Function(_FieldMetadataDto) _then;

/// Create a copy of FieldMetadataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? apiName = null,Object? type = null,Object? subtype = null,Object? required = freezed,Object? config = freezed,Object? permissions = freezed,Object? description = freezed,}) {
  return _then(_FieldMetadataDto(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: null == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as String,required: freezed == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool?,config: freezed == config ? _self._config : config // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,permissions: freezed == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<FieldPermissionDto>?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
