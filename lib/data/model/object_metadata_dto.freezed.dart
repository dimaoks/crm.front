// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'object_metadata_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ObjectMetadataDto {

 String get label; String get apiName; bool get isCustom; String? get description; List<FieldMetadataDto>? get fields;
/// Create a copy of ObjectMetadataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObjectMetadataDtoCopyWith<ObjectMetadataDto> get copyWith => _$ObjectMetadataDtoCopyWithImpl<ObjectMetadataDto>(this as ObjectMetadataDto, _$identity);

  /// Serializes this ObjectMetadataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObjectMetadataDto&&(identical(other.label, label) || other.label == label)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.isCustom, isCustom) || other.isCustom == isCustom)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.fields, fields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,apiName,isCustom,description,const DeepCollectionEquality().hash(fields));

@override
String toString() {
  return 'ObjectMetadataDto(label: $label, apiName: $apiName, isCustom: $isCustom, description: $description, fields: $fields)';
}


}

/// @nodoc
abstract mixin class $ObjectMetadataDtoCopyWith<$Res>  {
  factory $ObjectMetadataDtoCopyWith(ObjectMetadataDto value, $Res Function(ObjectMetadataDto) _then) = _$ObjectMetadataDtoCopyWithImpl;
@useResult
$Res call({
 String label, String apiName, bool isCustom, String? description, List<FieldMetadataDto>? fields
});




}
/// @nodoc
class _$ObjectMetadataDtoCopyWithImpl<$Res>
    implements $ObjectMetadataDtoCopyWith<$Res> {
  _$ObjectMetadataDtoCopyWithImpl(this._self, this._then);

  final ObjectMetadataDto _self;
  final $Res Function(ObjectMetadataDto) _then;

/// Create a copy of ObjectMetadataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? apiName = null,Object? isCustom = null,Object? description = freezed,Object? fields = freezed,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,isCustom: null == isCustom ? _self.isCustom : isCustom // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,fields: freezed == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as List<FieldMetadataDto>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ObjectMetadataDto].
extension ObjectMetadataDtoPatterns on ObjectMetadataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ObjectMetadataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ObjectMetadataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ObjectMetadataDto value)  $default,){
final _that = this;
switch (_that) {
case _ObjectMetadataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ObjectMetadataDto value)?  $default,){
final _that = this;
switch (_that) {
case _ObjectMetadataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String apiName,  bool isCustom,  String? description,  List<FieldMetadataDto>? fields)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ObjectMetadataDto() when $default != null:
return $default(_that.label,_that.apiName,_that.isCustom,_that.description,_that.fields);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String apiName,  bool isCustom,  String? description,  List<FieldMetadataDto>? fields)  $default,) {final _that = this;
switch (_that) {
case _ObjectMetadataDto():
return $default(_that.label,_that.apiName,_that.isCustom,_that.description,_that.fields);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String apiName,  bool isCustom,  String? description,  List<FieldMetadataDto>? fields)?  $default,) {final _that = this;
switch (_that) {
case _ObjectMetadataDto() when $default != null:
return $default(_that.label,_that.apiName,_that.isCustom,_that.description,_that.fields);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ObjectMetadataDto implements ObjectMetadataDto {
  const _ObjectMetadataDto({required this.label, required this.apiName, required this.isCustom, required this.description, final  List<FieldMetadataDto>? fields}): _fields = fields;
  factory _ObjectMetadataDto.fromJson(Map<String, dynamic> json) => _$ObjectMetadataDtoFromJson(json);

@override final  String label;
@override final  String apiName;
@override final  bool isCustom;
@override final  String? description;
 final  List<FieldMetadataDto>? _fields;
@override List<FieldMetadataDto>? get fields {
  final value = _fields;
  if (value == null) return null;
  if (_fields is EqualUnmodifiableListView) return _fields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ObjectMetadataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ObjectMetadataDtoCopyWith<_ObjectMetadataDto> get copyWith => __$ObjectMetadataDtoCopyWithImpl<_ObjectMetadataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ObjectMetadataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ObjectMetadataDto&&(identical(other.label, label) || other.label == label)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.isCustom, isCustom) || other.isCustom == isCustom)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other._fields, _fields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,apiName,isCustom,description,const DeepCollectionEquality().hash(_fields));

@override
String toString() {
  return 'ObjectMetadataDto(label: $label, apiName: $apiName, isCustom: $isCustom, description: $description, fields: $fields)';
}


}

/// @nodoc
abstract mixin class _$ObjectMetadataDtoCopyWith<$Res> implements $ObjectMetadataDtoCopyWith<$Res> {
  factory _$ObjectMetadataDtoCopyWith(_ObjectMetadataDto value, $Res Function(_ObjectMetadataDto) _then) = __$ObjectMetadataDtoCopyWithImpl;
@override @useResult
$Res call({
 String label, String apiName, bool isCustom, String? description, List<FieldMetadataDto>? fields
});




}
/// @nodoc
class __$ObjectMetadataDtoCopyWithImpl<$Res>
    implements _$ObjectMetadataDtoCopyWith<$Res> {
  __$ObjectMetadataDtoCopyWithImpl(this._self, this._then);

  final _ObjectMetadataDto _self;
  final $Res Function(_ObjectMetadataDto) _then;

/// Create a copy of ObjectMetadataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? apiName = null,Object? isCustom = null,Object? description = freezed,Object? fields = freezed,}) {
  return _then(_ObjectMetadataDto(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,isCustom: null == isCustom ? _self.isCustom : isCustom // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,fields: freezed == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as List<FieldMetadataDto>?,
  ));
}


}

// dart format on
