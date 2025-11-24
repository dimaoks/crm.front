// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'object_effect.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ObjectEffect {

 String get apiName;
/// Create a copy of ObjectEffect
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObjectEffectCopyWith<ObjectEffect> get copyWith => _$ObjectEffectCopyWithImpl<ObjectEffect>(this as ObjectEffect, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObjectEffect&&(identical(other.apiName, apiName) || other.apiName == apiName));
}


@override
int get hashCode => Object.hash(runtimeType,apiName);

@override
String toString() {
  return 'ObjectEffect(apiName: $apiName)';
}


}

/// @nodoc
abstract mixin class $ObjectEffectCopyWith<$Res>  {
  factory $ObjectEffectCopyWith(ObjectEffect value, $Res Function(ObjectEffect) _then) = _$ObjectEffectCopyWithImpl;
@useResult
$Res call({
 String apiName
});




}
/// @nodoc
class _$ObjectEffectCopyWithImpl<$Res>
    implements $ObjectEffectCopyWith<$Res> {
  _$ObjectEffectCopyWithImpl(this._self, this._then);

  final ObjectEffect _self;
  final $Res Function(ObjectEffect) _then;

/// Create a copy of ObjectEffect
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? apiName = null,}) {
  return _then(_self.copyWith(
apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ObjectEffect].
extension ObjectEffectPatterns on ObjectEffect {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ObjectCreatedEffect value)?  objectCreated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ObjectCreatedEffect() when objectCreated != null:
return objectCreated(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ObjectCreatedEffect value)  objectCreated,}){
final _that = this;
switch (_that) {
case ObjectCreatedEffect():
return objectCreated(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ObjectCreatedEffect value)?  objectCreated,}){
final _that = this;
switch (_that) {
case ObjectCreatedEffect() when objectCreated != null:
return objectCreated(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String apiName)?  objectCreated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ObjectCreatedEffect() when objectCreated != null:
return objectCreated(_that.apiName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String apiName)  objectCreated,}) {final _that = this;
switch (_that) {
case ObjectCreatedEffect():
return objectCreated(_that.apiName);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String apiName)?  objectCreated,}) {final _that = this;
switch (_that) {
case ObjectCreatedEffect() when objectCreated != null:
return objectCreated(_that.apiName);case _:
  return null;

}
}

}

/// @nodoc


class ObjectCreatedEffect implements ObjectEffect {
  const ObjectCreatedEffect({required this.apiName});
  

@override final  String apiName;

/// Create a copy of ObjectEffect
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObjectCreatedEffectCopyWith<ObjectCreatedEffect> get copyWith => _$ObjectCreatedEffectCopyWithImpl<ObjectCreatedEffect>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObjectCreatedEffect&&(identical(other.apiName, apiName) || other.apiName == apiName));
}


@override
int get hashCode => Object.hash(runtimeType,apiName);

@override
String toString() {
  return 'ObjectEffect.objectCreated(apiName: $apiName)';
}


}

/// @nodoc
abstract mixin class $ObjectCreatedEffectCopyWith<$Res> implements $ObjectEffectCopyWith<$Res> {
  factory $ObjectCreatedEffectCopyWith(ObjectCreatedEffect value, $Res Function(ObjectCreatedEffect) _then) = _$ObjectCreatedEffectCopyWithImpl;
@override @useResult
$Res call({
 String apiName
});




}
/// @nodoc
class _$ObjectCreatedEffectCopyWithImpl<$Res>
    implements $ObjectCreatedEffectCopyWith<$Res> {
  _$ObjectCreatedEffectCopyWithImpl(this._self, this._then);

  final ObjectCreatedEffect _self;
  final $Res Function(ObjectCreatedEffect) _then;

/// Create a copy of ObjectEffect
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? apiName = null,}) {
  return _then(ObjectCreatedEffect(
apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
