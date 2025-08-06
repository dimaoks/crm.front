// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'object_metadata.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ObjectMetadata {

 String get label; String get apiName;
/// Create a copy of ObjectMetadata
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObjectMetadataCopyWith<ObjectMetadata> get copyWith => _$ObjectMetadataCopyWithImpl<ObjectMetadata>(this as ObjectMetadata, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObjectMetadata&&(identical(other.label, label) || other.label == label)&&(identical(other.apiName, apiName) || other.apiName == apiName));
}


@override
int get hashCode => Object.hash(runtimeType,label,apiName);

@override
String toString() {
  return 'ObjectMetadata(label: $label, apiName: $apiName)';
}


}

/// @nodoc
abstract mixin class $ObjectMetadataCopyWith<$Res>  {
  factory $ObjectMetadataCopyWith(ObjectMetadata value, $Res Function(ObjectMetadata) _then) = _$ObjectMetadataCopyWithImpl;
@useResult
$Res call({
 String label, String apiName
});




}
/// @nodoc
class _$ObjectMetadataCopyWithImpl<$Res>
    implements $ObjectMetadataCopyWith<$Res> {
  _$ObjectMetadataCopyWithImpl(this._self, this._then);

  final ObjectMetadata _self;
  final $Res Function(ObjectMetadata) _then;

/// Create a copy of ObjectMetadata
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? apiName = null,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ObjectMetadata].
extension ObjectMetadataPatterns on ObjectMetadata {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ObjectMetadata value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ObjectMetadata() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ObjectMetadata value)  $default,){
final _that = this;
switch (_that) {
case _ObjectMetadata():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ObjectMetadata value)?  $default,){
final _that = this;
switch (_that) {
case _ObjectMetadata() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String apiName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ObjectMetadata() when $default != null:
return $default(_that.label,_that.apiName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String apiName)  $default,) {final _that = this;
switch (_that) {
case _ObjectMetadata():
return $default(_that.label,_that.apiName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String apiName)?  $default,) {final _that = this;
switch (_that) {
case _ObjectMetadata() when $default != null:
return $default(_that.label,_that.apiName);case _:
  return null;

}
}

}

/// @nodoc


class _ObjectMetadata extends ObjectMetadata {
  const _ObjectMetadata({required this.label, required this.apiName}): super._();
  

@override final  String label;
@override final  String apiName;

/// Create a copy of ObjectMetadata
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ObjectMetadataCopyWith<_ObjectMetadata> get copyWith => __$ObjectMetadataCopyWithImpl<_ObjectMetadata>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ObjectMetadata&&(identical(other.label, label) || other.label == label)&&(identical(other.apiName, apiName) || other.apiName == apiName));
}


@override
int get hashCode => Object.hash(runtimeType,label,apiName);

@override
String toString() {
  return 'ObjectMetadata(label: $label, apiName: $apiName)';
}


}

/// @nodoc
abstract mixin class _$ObjectMetadataCopyWith<$Res> implements $ObjectMetadataCopyWith<$Res> {
  factory _$ObjectMetadataCopyWith(_ObjectMetadata value, $Res Function(_ObjectMetadata) _then) = __$ObjectMetadataCopyWithImpl;
@override @useResult
$Res call({
 String label, String apiName
});




}
/// @nodoc
class __$ObjectMetadataCopyWithImpl<$Res>
    implements _$ObjectMetadataCopyWith<$Res> {
  __$ObjectMetadataCopyWithImpl(this._self, this._then);

  final _ObjectMetadata _self;
  final $Res Function(_ObjectMetadata) _then;

/// Create a copy of ObjectMetadata
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? apiName = null,}) {
  return _then(_ObjectMetadata(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
