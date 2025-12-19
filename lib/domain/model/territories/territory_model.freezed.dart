// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'territory_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TerritoryModel {

 String get name;
/// Create a copy of TerritoryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TerritoryModelCopyWith<TerritoryModel> get copyWith => _$TerritoryModelCopyWithImpl<TerritoryModel>(this as TerritoryModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TerritoryModel&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'TerritoryModel(name: $name)';
}


}

/// @nodoc
abstract mixin class $TerritoryModelCopyWith<$Res>  {
  factory $TerritoryModelCopyWith(TerritoryModel value, $Res Function(TerritoryModel) _then) = _$TerritoryModelCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$TerritoryModelCopyWithImpl<$Res>
    implements $TerritoryModelCopyWith<$Res> {
  _$TerritoryModelCopyWithImpl(this._self, this._then);

  final TerritoryModel _self;
  final $Res Function(TerritoryModel) _then;

/// Create a copy of TerritoryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TerritoryModel].
extension TerritoryModelPatterns on TerritoryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TerritoryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TerritoryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TerritoryModel value)  $default,){
final _that = this;
switch (_that) {
case _TerritoryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TerritoryModel value)?  $default,){
final _that = this;
switch (_that) {
case _TerritoryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TerritoryModel() when $default != null:
return $default(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name)  $default,) {final _that = this;
switch (_that) {
case _TerritoryModel():
return $default(_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name)?  $default,) {final _that = this;
switch (_that) {
case _TerritoryModel() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _TerritoryModel implements TerritoryModel {
  const _TerritoryModel({required this.name});
  

@override final  String name;

/// Create a copy of TerritoryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TerritoryModelCopyWith<_TerritoryModel> get copyWith => __$TerritoryModelCopyWithImpl<_TerritoryModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TerritoryModel&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'TerritoryModel(name: $name)';
}


}

/// @nodoc
abstract mixin class _$TerritoryModelCopyWith<$Res> implements $TerritoryModelCopyWith<$Res> {
  factory _$TerritoryModelCopyWith(_TerritoryModel value, $Res Function(_TerritoryModel) _then) = __$TerritoryModelCopyWithImpl;
@override @useResult
$Res call({
 String name
});




}
/// @nodoc
class __$TerritoryModelCopyWithImpl<$Res>
    implements _$TerritoryModelCopyWith<$Res> {
  __$TerritoryModelCopyWithImpl(this._self, this._then);

  final _TerritoryModel _self;
  final $Res Function(_TerritoryModel) _then;

/// Create a copy of TerritoryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_TerritoryModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
