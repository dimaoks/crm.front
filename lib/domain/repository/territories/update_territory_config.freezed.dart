// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_territory_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UpdateTerritoryConfig {

 String get apiName; String? get name; DateTime? get dateFrom; DateTime? get dateTo; TerritoryModelStatus? get status;
/// Create a copy of UpdateTerritoryConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateTerritoryConfigCopyWith<UpdateTerritoryConfig> get copyWith => _$UpdateTerritoryConfigCopyWithImpl<UpdateTerritoryConfig>(this as UpdateTerritoryConfig, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateTerritoryConfig&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.name, name) || other.name == name)&&(identical(other.dateFrom, dateFrom) || other.dateFrom == dateFrom)&&(identical(other.dateTo, dateTo) || other.dateTo == dateTo)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,apiName,name,dateFrom,dateTo,status);

@override
String toString() {
  return 'UpdateTerritoryConfig(apiName: $apiName, name: $name, dateFrom: $dateFrom, dateTo: $dateTo, status: $status)';
}


}

/// @nodoc
abstract mixin class $UpdateTerritoryConfigCopyWith<$Res>  {
  factory $UpdateTerritoryConfigCopyWith(UpdateTerritoryConfig value, $Res Function(UpdateTerritoryConfig) _then) = _$UpdateTerritoryConfigCopyWithImpl;
@useResult
$Res call({
 String apiName, String? name, DateTime? dateFrom, DateTime? dateTo, TerritoryModelStatus? status
});




}
/// @nodoc
class _$UpdateTerritoryConfigCopyWithImpl<$Res>
    implements $UpdateTerritoryConfigCopyWith<$Res> {
  _$UpdateTerritoryConfigCopyWithImpl(this._self, this._then);

  final UpdateTerritoryConfig _self;
  final $Res Function(UpdateTerritoryConfig) _then;

/// Create a copy of UpdateTerritoryConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? apiName = null,Object? name = freezed,Object? dateFrom = freezed,Object? dateTo = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,dateFrom: freezed == dateFrom ? _self.dateFrom : dateFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,dateTo: freezed == dateTo ? _self.dateTo : dateTo // ignore: cast_nullable_to_non_nullable
as DateTime?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TerritoryModelStatus?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateTerritoryConfig].
extension UpdateTerritoryConfigPatterns on UpdateTerritoryConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateTerritoryConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateTerritoryConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateTerritoryConfig value)  $default,){
final _that = this;
switch (_that) {
case _UpdateTerritoryConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateTerritoryConfig value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateTerritoryConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String apiName,  String? name,  DateTime? dateFrom,  DateTime? dateTo,  TerritoryModelStatus? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateTerritoryConfig() when $default != null:
return $default(_that.apiName,_that.name,_that.dateFrom,_that.dateTo,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String apiName,  String? name,  DateTime? dateFrom,  DateTime? dateTo,  TerritoryModelStatus? status)  $default,) {final _that = this;
switch (_that) {
case _UpdateTerritoryConfig():
return $default(_that.apiName,_that.name,_that.dateFrom,_that.dateTo,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String apiName,  String? name,  DateTime? dateFrom,  DateTime? dateTo,  TerritoryModelStatus? status)?  $default,) {final _that = this;
switch (_that) {
case _UpdateTerritoryConfig() when $default != null:
return $default(_that.apiName,_that.name,_that.dateFrom,_that.dateTo,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _UpdateTerritoryConfig implements UpdateTerritoryConfig {
  const _UpdateTerritoryConfig({required this.apiName, this.name, this.dateFrom, this.dateTo, this.status});
  

@override final  String apiName;
@override final  String? name;
@override final  DateTime? dateFrom;
@override final  DateTime? dateTo;
@override final  TerritoryModelStatus? status;

/// Create a copy of UpdateTerritoryConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateTerritoryConfigCopyWith<_UpdateTerritoryConfig> get copyWith => __$UpdateTerritoryConfigCopyWithImpl<_UpdateTerritoryConfig>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateTerritoryConfig&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.name, name) || other.name == name)&&(identical(other.dateFrom, dateFrom) || other.dateFrom == dateFrom)&&(identical(other.dateTo, dateTo) || other.dateTo == dateTo)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,apiName,name,dateFrom,dateTo,status);

@override
String toString() {
  return 'UpdateTerritoryConfig(apiName: $apiName, name: $name, dateFrom: $dateFrom, dateTo: $dateTo, status: $status)';
}


}

/// @nodoc
abstract mixin class _$UpdateTerritoryConfigCopyWith<$Res> implements $UpdateTerritoryConfigCopyWith<$Res> {
  factory _$UpdateTerritoryConfigCopyWith(_UpdateTerritoryConfig value, $Res Function(_UpdateTerritoryConfig) _then) = __$UpdateTerritoryConfigCopyWithImpl;
@override @useResult
$Res call({
 String apiName, String? name, DateTime? dateFrom, DateTime? dateTo, TerritoryModelStatus? status
});




}
/// @nodoc
class __$UpdateTerritoryConfigCopyWithImpl<$Res>
    implements _$UpdateTerritoryConfigCopyWith<$Res> {
  __$UpdateTerritoryConfigCopyWithImpl(this._self, this._then);

  final _UpdateTerritoryConfig _self;
  final $Res Function(_UpdateTerritoryConfig) _then;

/// Create a copy of UpdateTerritoryConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? apiName = null,Object? name = freezed,Object? dateFrom = freezed,Object? dateTo = freezed,Object? status = freezed,}) {
  return _then(_UpdateTerritoryConfig(
apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,dateFrom: freezed == dateFrom ? _self.dateFrom : dateFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,dateTo: freezed == dateTo ? _self.dateTo : dateTo // ignore: cast_nullable_to_non_nullable
as DateTime?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TerritoryModelStatus?,
  ));
}


}

// dart format on
