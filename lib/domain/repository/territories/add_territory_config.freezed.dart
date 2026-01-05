// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_territory_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddTerritoryConfig {

 String get name; String get apiName; DateTime get dateFrom; DateTime get dateTo; TerritoryModelStatus get status;
/// Create a copy of AddTerritoryConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddTerritoryConfigCopyWith<AddTerritoryConfig> get copyWith => _$AddTerritoryConfigCopyWithImpl<AddTerritoryConfig>(this as AddTerritoryConfig, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddTerritoryConfig&&(identical(other.name, name) || other.name == name)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.dateFrom, dateFrom) || other.dateFrom == dateFrom)&&(identical(other.dateTo, dateTo) || other.dateTo == dateTo)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,name,apiName,dateFrom,dateTo,status);

@override
String toString() {
  return 'AddTerritoryConfig(name: $name, apiName: $apiName, dateFrom: $dateFrom, dateTo: $dateTo, status: $status)';
}


}

/// @nodoc
abstract mixin class $AddTerritoryConfigCopyWith<$Res>  {
  factory $AddTerritoryConfigCopyWith(AddTerritoryConfig value, $Res Function(AddTerritoryConfig) _then) = _$AddTerritoryConfigCopyWithImpl;
@useResult
$Res call({
 String name, String apiName, DateTime dateFrom, DateTime dateTo, TerritoryModelStatus status
});




}
/// @nodoc
class _$AddTerritoryConfigCopyWithImpl<$Res>
    implements $AddTerritoryConfigCopyWith<$Res> {
  _$AddTerritoryConfigCopyWithImpl(this._self, this._then);

  final AddTerritoryConfig _self;
  final $Res Function(AddTerritoryConfig) _then;

/// Create a copy of AddTerritoryConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? apiName = null,Object? dateFrom = null,Object? dateTo = null,Object? status = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,dateFrom: null == dateFrom ? _self.dateFrom : dateFrom // ignore: cast_nullable_to_non_nullable
as DateTime,dateTo: null == dateTo ? _self.dateTo : dateTo // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TerritoryModelStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [AddTerritoryConfig].
extension AddTerritoryConfigPatterns on AddTerritoryConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddTerritoryConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddTerritoryConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddTerritoryConfig value)  $default,){
final _that = this;
switch (_that) {
case _AddTerritoryConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddTerritoryConfig value)?  $default,){
final _that = this;
switch (_that) {
case _AddTerritoryConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String apiName,  DateTime dateFrom,  DateTime dateTo,  TerritoryModelStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddTerritoryConfig() when $default != null:
return $default(_that.name,_that.apiName,_that.dateFrom,_that.dateTo,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String apiName,  DateTime dateFrom,  DateTime dateTo,  TerritoryModelStatus status)  $default,) {final _that = this;
switch (_that) {
case _AddTerritoryConfig():
return $default(_that.name,_that.apiName,_that.dateFrom,_that.dateTo,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String apiName,  DateTime dateFrom,  DateTime dateTo,  TerritoryModelStatus status)?  $default,) {final _that = this;
switch (_that) {
case _AddTerritoryConfig() when $default != null:
return $default(_that.name,_that.apiName,_that.dateFrom,_that.dateTo,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _AddTerritoryConfig implements AddTerritoryConfig {
  const _AddTerritoryConfig({required this.name, required this.apiName, required this.dateFrom, required this.dateTo, required this.status});
  

@override final  String name;
@override final  String apiName;
@override final  DateTime dateFrom;
@override final  DateTime dateTo;
@override final  TerritoryModelStatus status;

/// Create a copy of AddTerritoryConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddTerritoryConfigCopyWith<_AddTerritoryConfig> get copyWith => __$AddTerritoryConfigCopyWithImpl<_AddTerritoryConfig>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddTerritoryConfig&&(identical(other.name, name) || other.name == name)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.dateFrom, dateFrom) || other.dateFrom == dateFrom)&&(identical(other.dateTo, dateTo) || other.dateTo == dateTo)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,name,apiName,dateFrom,dateTo,status);

@override
String toString() {
  return 'AddTerritoryConfig(name: $name, apiName: $apiName, dateFrom: $dateFrom, dateTo: $dateTo, status: $status)';
}


}

/// @nodoc
abstract mixin class _$AddTerritoryConfigCopyWith<$Res> implements $AddTerritoryConfigCopyWith<$Res> {
  factory _$AddTerritoryConfigCopyWith(_AddTerritoryConfig value, $Res Function(_AddTerritoryConfig) _then) = __$AddTerritoryConfigCopyWithImpl;
@override @useResult
$Res call({
 String name, String apiName, DateTime dateFrom, DateTime dateTo, TerritoryModelStatus status
});




}
/// @nodoc
class __$AddTerritoryConfigCopyWithImpl<$Res>
    implements _$AddTerritoryConfigCopyWith<$Res> {
  __$AddTerritoryConfigCopyWithImpl(this._self, this._then);

  final _AddTerritoryConfig _self;
  final $Res Function(_AddTerritoryConfig) _then;

/// Create a copy of AddTerritoryConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? apiName = null,Object? dateFrom = null,Object? dateTo = null,Object? status = null,}) {
  return _then(_AddTerritoryConfig(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,dateFrom: null == dateFrom ? _self.dateFrom : dateFrom // ignore: cast_nullable_to_non_nullable
as DateTime,dateTo: null == dateTo ? _self.dateTo : dateTo // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TerritoryModelStatus,
  ));
}


}

// dart format on
