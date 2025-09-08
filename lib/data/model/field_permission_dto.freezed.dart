// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'field_permission_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FieldPermissionDto {

 String get permissionSetApiName; bool? get read; bool? get write;
/// Create a copy of FieldPermissionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FieldPermissionDtoCopyWith<FieldPermissionDto> get copyWith => _$FieldPermissionDtoCopyWithImpl<FieldPermissionDto>(this as FieldPermissionDto, _$identity);

  /// Serializes this FieldPermissionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FieldPermissionDto&&(identical(other.permissionSetApiName, permissionSetApiName) || other.permissionSetApiName == permissionSetApiName)&&(identical(other.read, read) || other.read == read)&&(identical(other.write, write) || other.write == write));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,permissionSetApiName,read,write);

@override
String toString() {
  return 'FieldPermissionDto(permissionSetApiName: $permissionSetApiName, read: $read, write: $write)';
}


}

/// @nodoc
abstract mixin class $FieldPermissionDtoCopyWith<$Res>  {
  factory $FieldPermissionDtoCopyWith(FieldPermissionDto value, $Res Function(FieldPermissionDto) _then) = _$FieldPermissionDtoCopyWithImpl;
@useResult
$Res call({
 String permissionSetApiName, bool? read, bool? write
});




}
/// @nodoc
class _$FieldPermissionDtoCopyWithImpl<$Res>
    implements $FieldPermissionDtoCopyWith<$Res> {
  _$FieldPermissionDtoCopyWithImpl(this._self, this._then);

  final FieldPermissionDto _self;
  final $Res Function(FieldPermissionDto) _then;

/// Create a copy of FieldPermissionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? permissionSetApiName = null,Object? read = freezed,Object? write = freezed,}) {
  return _then(_self.copyWith(
permissionSetApiName: null == permissionSetApiName ? _self.permissionSetApiName : permissionSetApiName // ignore: cast_nullable_to_non_nullable
as String,read: freezed == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool?,write: freezed == write ? _self.write : write // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [FieldPermissionDto].
extension FieldPermissionDtoPatterns on FieldPermissionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FieldPermissionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FieldPermissionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FieldPermissionDto value)  $default,){
final _that = this;
switch (_that) {
case _FieldPermissionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FieldPermissionDto value)?  $default,){
final _that = this;
switch (_that) {
case _FieldPermissionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String permissionSetApiName,  bool? read,  bool? write)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FieldPermissionDto() when $default != null:
return $default(_that.permissionSetApiName,_that.read,_that.write);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String permissionSetApiName,  bool? read,  bool? write)  $default,) {final _that = this;
switch (_that) {
case _FieldPermissionDto():
return $default(_that.permissionSetApiName,_that.read,_that.write);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String permissionSetApiName,  bool? read,  bool? write)?  $default,) {final _that = this;
switch (_that) {
case _FieldPermissionDto() when $default != null:
return $default(_that.permissionSetApiName,_that.read,_that.write);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FieldPermissionDto implements FieldPermissionDto {
  const _FieldPermissionDto({required this.permissionSetApiName, required this.read, required this.write});
  factory _FieldPermissionDto.fromJson(Map<String, dynamic> json) => _$FieldPermissionDtoFromJson(json);

@override final  String permissionSetApiName;
@override final  bool? read;
@override final  bool? write;

/// Create a copy of FieldPermissionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FieldPermissionDtoCopyWith<_FieldPermissionDto> get copyWith => __$FieldPermissionDtoCopyWithImpl<_FieldPermissionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FieldPermissionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FieldPermissionDto&&(identical(other.permissionSetApiName, permissionSetApiName) || other.permissionSetApiName == permissionSetApiName)&&(identical(other.read, read) || other.read == read)&&(identical(other.write, write) || other.write == write));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,permissionSetApiName,read,write);

@override
String toString() {
  return 'FieldPermissionDto(permissionSetApiName: $permissionSetApiName, read: $read, write: $write)';
}


}

/// @nodoc
abstract mixin class _$FieldPermissionDtoCopyWith<$Res> implements $FieldPermissionDtoCopyWith<$Res> {
  factory _$FieldPermissionDtoCopyWith(_FieldPermissionDto value, $Res Function(_FieldPermissionDto) _then) = __$FieldPermissionDtoCopyWithImpl;
@override @useResult
$Res call({
 String permissionSetApiName, bool? read, bool? write
});




}
/// @nodoc
class __$FieldPermissionDtoCopyWithImpl<$Res>
    implements _$FieldPermissionDtoCopyWith<$Res> {
  __$FieldPermissionDtoCopyWithImpl(this._self, this._then);

  final _FieldPermissionDto _self;
  final $Res Function(_FieldPermissionDto) _then;

/// Create a copy of FieldPermissionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? permissionSetApiName = null,Object? read = freezed,Object? write = freezed,}) {
  return _then(_FieldPermissionDto(
permissionSetApiName: null == permissionSetApiName ? _self.permissionSetApiName : permissionSetApiName // ignore: cast_nullable_to_non_nullable
as String,read: freezed == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool?,write: freezed == write ? _self.write : write // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
