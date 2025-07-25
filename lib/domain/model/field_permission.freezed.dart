// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'field_permission.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FieldPermission {

 String get id; bool get read; bool get write;
/// Create a copy of FieldPermission
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FieldPermissionCopyWith<FieldPermission> get copyWith => _$FieldPermissionCopyWithImpl<FieldPermission>(this as FieldPermission, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FieldPermission&&(identical(other.id, id) || other.id == id)&&(identical(other.read, read) || other.read == read)&&(identical(other.write, write) || other.write == write));
}


@override
int get hashCode => Object.hash(runtimeType,id,read,write);

@override
String toString() {
  return 'FieldPermission(id: $id, read: $read, write: $write)';
}


}

/// @nodoc
abstract mixin class $FieldPermissionCopyWith<$Res>  {
  factory $FieldPermissionCopyWith(FieldPermission value, $Res Function(FieldPermission) _then) = _$FieldPermissionCopyWithImpl;
@useResult
$Res call({
 String id, bool read, bool write
});




}
/// @nodoc
class _$FieldPermissionCopyWithImpl<$Res>
    implements $FieldPermissionCopyWith<$Res> {
  _$FieldPermissionCopyWithImpl(this._self, this._then);

  final FieldPermission _self;
  final $Res Function(FieldPermission) _then;

/// Create a copy of FieldPermission
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? read = null,Object? write = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,write: null == write ? _self.write : write // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FieldPermission].
extension FieldPermissionPatterns on FieldPermission {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FieldPermission value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FieldPermission() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FieldPermission value)  $default,){
final _that = this;
switch (_that) {
case _FieldPermission():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FieldPermission value)?  $default,){
final _that = this;
switch (_that) {
case _FieldPermission() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  bool read,  bool write)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FieldPermission() when $default != null:
return $default(_that.id,_that.read,_that.write);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  bool read,  bool write)  $default,) {final _that = this;
switch (_that) {
case _FieldPermission():
return $default(_that.id,_that.read,_that.write);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  bool read,  bool write)?  $default,) {final _that = this;
switch (_that) {
case _FieldPermission() when $default != null:
return $default(_that.id,_that.read,_that.write);case _:
  return null;

}
}

}

/// @nodoc


class _FieldPermission extends FieldPermission {
  const _FieldPermission({required this.id, this.read = false, this.write = false}): super._();
  

@override final  String id;
@override@JsonKey() final  bool read;
@override@JsonKey() final  bool write;

/// Create a copy of FieldPermission
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FieldPermissionCopyWith<_FieldPermission> get copyWith => __$FieldPermissionCopyWithImpl<_FieldPermission>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FieldPermission&&(identical(other.id, id) || other.id == id)&&(identical(other.read, read) || other.read == read)&&(identical(other.write, write) || other.write == write));
}


@override
int get hashCode => Object.hash(runtimeType,id,read,write);

@override
String toString() {
  return 'FieldPermission(id: $id, read: $read, write: $write)';
}


}

/// @nodoc
abstract mixin class _$FieldPermissionCopyWith<$Res> implements $FieldPermissionCopyWith<$Res> {
  factory _$FieldPermissionCopyWith(_FieldPermission value, $Res Function(_FieldPermission) _then) = __$FieldPermissionCopyWithImpl;
@override @useResult
$Res call({
 String id, bool read, bool write
});




}
/// @nodoc
class __$FieldPermissionCopyWithImpl<$Res>
    implements _$FieldPermissionCopyWith<$Res> {
  __$FieldPermissionCopyWithImpl(this._self, this._then);

  final _FieldPermission _self;
  final $Res Function(_FieldPermission) _then;

/// Create a copy of FieldPermission
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? read = null,Object? write = null,}) {
  return _then(_FieldPermission(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,write: null == write ? _self.write : write // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
