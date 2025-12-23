// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_territories_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GetTerritoriesConfig {

 TerritoryModel get territoryModel; int get page; int get limit;
/// Create a copy of GetTerritoriesConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetTerritoriesConfigCopyWith<GetTerritoriesConfig> get copyWith => _$GetTerritoriesConfigCopyWithImpl<GetTerritoriesConfig>(this as GetTerritoriesConfig, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetTerritoriesConfig&&(identical(other.territoryModel, territoryModel) || other.territoryModel == territoryModel)&&(identical(other.page, page) || other.page == page)&&(identical(other.limit, limit) || other.limit == limit));
}


@override
int get hashCode => Object.hash(runtimeType,territoryModel,page,limit);

@override
String toString() {
  return 'GetTerritoriesConfig(territoryModel: $territoryModel, page: $page, limit: $limit)';
}


}

/// @nodoc
abstract mixin class $GetTerritoriesConfigCopyWith<$Res>  {
  factory $GetTerritoriesConfigCopyWith(GetTerritoriesConfig value, $Res Function(GetTerritoriesConfig) _then) = _$GetTerritoriesConfigCopyWithImpl;
@useResult
$Res call({
 TerritoryModel territoryModel, int page, int limit
});


$TerritoryModelCopyWith<$Res> get territoryModel;

}
/// @nodoc
class _$GetTerritoriesConfigCopyWithImpl<$Res>
    implements $GetTerritoriesConfigCopyWith<$Res> {
  _$GetTerritoriesConfigCopyWithImpl(this._self, this._then);

  final GetTerritoriesConfig _self;
  final $Res Function(GetTerritoriesConfig) _then;

/// Create a copy of GetTerritoriesConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? territoryModel = null,Object? page = null,Object? limit = null,}) {
  return _then(_self.copyWith(
territoryModel: null == territoryModel ? _self.territoryModel : territoryModel // ignore: cast_nullable_to_non_nullable
as TerritoryModel,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of GetTerritoriesConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TerritoryModelCopyWith<$Res> get territoryModel {
  
  return $TerritoryModelCopyWith<$Res>(_self.territoryModel, (value) {
    return _then(_self.copyWith(territoryModel: value));
  });
}
}


/// Adds pattern-matching-related methods to [GetTerritoriesConfig].
extension GetTerritoriesConfigPatterns on GetTerritoriesConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetTerritoriesConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetTerritoriesConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetTerritoriesConfig value)  $default,){
final _that = this;
switch (_that) {
case _GetTerritoriesConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetTerritoriesConfig value)?  $default,){
final _that = this;
switch (_that) {
case _GetTerritoriesConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TerritoryModel territoryModel,  int page,  int limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetTerritoriesConfig() when $default != null:
return $default(_that.territoryModel,_that.page,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TerritoryModel territoryModel,  int page,  int limit)  $default,) {final _that = this;
switch (_that) {
case _GetTerritoriesConfig():
return $default(_that.territoryModel,_that.page,_that.limit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TerritoryModel territoryModel,  int page,  int limit)?  $default,) {final _that = this;
switch (_that) {
case _GetTerritoriesConfig() when $default != null:
return $default(_that.territoryModel,_that.page,_that.limit);case _:
  return null;

}
}

}

/// @nodoc


class _GetTerritoriesConfig implements GetTerritoriesConfig {
  const _GetTerritoriesConfig({required this.territoryModel, required this.page, required this.limit});
  

@override final  TerritoryModel territoryModel;
@override final  int page;
@override final  int limit;

/// Create a copy of GetTerritoriesConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetTerritoriesConfigCopyWith<_GetTerritoriesConfig> get copyWith => __$GetTerritoriesConfigCopyWithImpl<_GetTerritoriesConfig>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetTerritoriesConfig&&(identical(other.territoryModel, territoryModel) || other.territoryModel == territoryModel)&&(identical(other.page, page) || other.page == page)&&(identical(other.limit, limit) || other.limit == limit));
}


@override
int get hashCode => Object.hash(runtimeType,territoryModel,page,limit);

@override
String toString() {
  return 'GetTerritoriesConfig(territoryModel: $territoryModel, page: $page, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$GetTerritoriesConfigCopyWith<$Res> implements $GetTerritoriesConfigCopyWith<$Res> {
  factory _$GetTerritoriesConfigCopyWith(_GetTerritoriesConfig value, $Res Function(_GetTerritoriesConfig) _then) = __$GetTerritoriesConfigCopyWithImpl;
@override @useResult
$Res call({
 TerritoryModel territoryModel, int page, int limit
});


@override $TerritoryModelCopyWith<$Res> get territoryModel;

}
/// @nodoc
class __$GetTerritoriesConfigCopyWithImpl<$Res>
    implements _$GetTerritoriesConfigCopyWith<$Res> {
  __$GetTerritoriesConfigCopyWithImpl(this._self, this._then);

  final _GetTerritoriesConfig _self;
  final $Res Function(_GetTerritoriesConfig) _then;

/// Create a copy of GetTerritoriesConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? territoryModel = null,Object? page = null,Object? limit = null,}) {
  return _then(_GetTerritoriesConfig(
territoryModel: null == territoryModel ? _self.territoryModel : territoryModel // ignore: cast_nullable_to_non_nullable
as TerritoryModel,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of GetTerritoriesConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TerritoryModelCopyWith<$Res> get territoryModel {
  
  return $TerritoryModelCopyWith<$Res>(_self.territoryModel, (value) {
    return _then(_self.copyWith(territoryModel: value));
  });
}
}

// dart format on
