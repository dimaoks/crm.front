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

 String get id; String get label; String get apiName; ObjectType get type; String get description;
/// Create a copy of ObjectMetadata
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObjectMetadataCopyWith<ObjectMetadata> get copyWith => _$ObjectMetadataCopyWithImpl<ObjectMetadata>(this as ObjectMetadata, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObjectMetadata&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,id,label,apiName,type,description);

@override
String toString() {
  return 'ObjectMetadata(id: $id, label: $label, apiName: $apiName, type: $type, description: $description)';
}


}

/// @nodoc
abstract mixin class $ObjectMetadataCopyWith<$Res>  {
  factory $ObjectMetadataCopyWith(ObjectMetadata value, $Res Function(ObjectMetadata) _then) = _$ObjectMetadataCopyWithImpl;
@useResult
$Res call({
 String id, String label, String apiName, ObjectType type, String description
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? apiName = null,Object? type = null,Object? description = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ObjectType,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label,  String apiName,  ObjectType type,  String description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ObjectMetadata() when $default != null:
return $default(_that.id,_that.label,_that.apiName,_that.type,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label,  String apiName,  ObjectType type,  String description)  $default,) {final _that = this;
switch (_that) {
case _ObjectMetadata():
return $default(_that.id,_that.label,_that.apiName,_that.type,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label,  String apiName,  ObjectType type,  String description)?  $default,) {final _that = this;
switch (_that) {
case _ObjectMetadata() when $default != null:
return $default(_that.id,_that.label,_that.apiName,_that.type,_that.description);case _:
  return null;

}
}

}

/// @nodoc


class _ObjectMetadata extends ObjectMetadata {
  const _ObjectMetadata({required this.id, required this.label, required this.apiName, required this.type, required this.description}): super._();
  

@override final  String id;
@override final  String label;
@override final  String apiName;
@override final  ObjectType type;
@override final  String description;

/// Create a copy of ObjectMetadata
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ObjectMetadataCopyWith<_ObjectMetadata> get copyWith => __$ObjectMetadataCopyWithImpl<_ObjectMetadata>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ObjectMetadata&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,id,label,apiName,type,description);

@override
String toString() {
  return 'ObjectMetadata(id: $id, label: $label, apiName: $apiName, type: $type, description: $description)';
}


}

/// @nodoc
abstract mixin class _$ObjectMetadataCopyWith<$Res> implements $ObjectMetadataCopyWith<$Res> {
  factory _$ObjectMetadataCopyWith(_ObjectMetadata value, $Res Function(_ObjectMetadata) _then) = __$ObjectMetadataCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, String apiName, ObjectType type, String description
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? apiName = null,Object? type = null,Object? description = null,}) {
  return _then(_ObjectMetadata(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ObjectType,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
