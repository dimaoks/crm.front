// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_territory_models_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GetTerritoryModelsConfig {

 String? get searchText; int get limit; String? get after;
/// Create a copy of GetTerritoryModelsConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetTerritoryModelsConfigCopyWith<GetTerritoryModelsConfig> get copyWith => _$GetTerritoryModelsConfigCopyWithImpl<GetTerritoryModelsConfig>(this as GetTerritoryModelsConfig, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetTerritoryModelsConfig&&(identical(other.searchText, searchText) || other.searchText == searchText)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.after, after) || other.after == after));
}


@override
int get hashCode => Object.hash(runtimeType,searchText,limit,after);

@override
String toString() {
  return 'GetTerritoryModelsConfig(searchText: $searchText, limit: $limit, after: $after)';
}


}

/// @nodoc
abstract mixin class $GetTerritoryModelsConfigCopyWith<$Res>  {
  factory $GetTerritoryModelsConfigCopyWith(GetTerritoryModelsConfig value, $Res Function(GetTerritoryModelsConfig) _then) = _$GetTerritoryModelsConfigCopyWithImpl;
@useResult
$Res call({
 String? searchText, int limit, String? after
});




}
/// @nodoc
class _$GetTerritoryModelsConfigCopyWithImpl<$Res>
    implements $GetTerritoryModelsConfigCopyWith<$Res> {
  _$GetTerritoryModelsConfigCopyWithImpl(this._self, this._then);

  final GetTerritoryModelsConfig _self;
  final $Res Function(GetTerritoryModelsConfig) _then;

/// Create a copy of GetTerritoryModelsConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? searchText = freezed,Object? limit = null,Object? after = freezed,}) {
  return _then(_self.copyWith(
searchText: freezed == searchText ? _self.searchText : searchText // ignore: cast_nullable_to_non_nullable
as String?,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,after: freezed == after ? _self.after : after // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GetTerritoryModelsConfig].
extension GetTerritoryModelsConfigPatterns on GetTerritoryModelsConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetTerritoryModelsConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetTerritoryModelsConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetTerritoryModelsConfig value)  $default,){
final _that = this;
switch (_that) {
case _GetTerritoryModelsConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetTerritoryModelsConfig value)?  $default,){
final _that = this;
switch (_that) {
case _GetTerritoryModelsConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? searchText,  int limit,  String? after)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetTerritoryModelsConfig() when $default != null:
return $default(_that.searchText,_that.limit,_that.after);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? searchText,  int limit,  String? after)  $default,) {final _that = this;
switch (_that) {
case _GetTerritoryModelsConfig():
return $default(_that.searchText,_that.limit,_that.after);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? searchText,  int limit,  String? after)?  $default,) {final _that = this;
switch (_that) {
case _GetTerritoryModelsConfig() when $default != null:
return $default(_that.searchText,_that.limit,_that.after);case _:
  return null;

}
}

}

/// @nodoc


class _GetTerritoryModelsConfig implements GetTerritoryModelsConfig {
  const _GetTerritoryModelsConfig({required this.searchText, required this.limit, required this.after});
  

@override final  String? searchText;
@override final  int limit;
@override final  String? after;

/// Create a copy of GetTerritoryModelsConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetTerritoryModelsConfigCopyWith<_GetTerritoryModelsConfig> get copyWith => __$GetTerritoryModelsConfigCopyWithImpl<_GetTerritoryModelsConfig>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetTerritoryModelsConfig&&(identical(other.searchText, searchText) || other.searchText == searchText)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.after, after) || other.after == after));
}


@override
int get hashCode => Object.hash(runtimeType,searchText,limit,after);

@override
String toString() {
  return 'GetTerritoryModelsConfig(searchText: $searchText, limit: $limit, after: $after)';
}


}

/// @nodoc
abstract mixin class _$GetTerritoryModelsConfigCopyWith<$Res> implements $GetTerritoryModelsConfigCopyWith<$Res> {
  factory _$GetTerritoryModelsConfigCopyWith(_GetTerritoryModelsConfig value, $Res Function(_GetTerritoryModelsConfig) _then) = __$GetTerritoryModelsConfigCopyWithImpl;
@override @useResult
$Res call({
 String? searchText, int limit, String? after
});




}
/// @nodoc
class __$GetTerritoryModelsConfigCopyWithImpl<$Res>
    implements _$GetTerritoryModelsConfigCopyWith<$Res> {
  __$GetTerritoryModelsConfigCopyWithImpl(this._self, this._then);

  final _GetTerritoryModelsConfig _self;
  final $Res Function(_GetTerritoryModelsConfig) _then;

/// Create a copy of GetTerritoryModelsConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? searchText = freezed,Object? limit = null,Object? after = freezed,}) {
  return _then(_GetTerritoryModelsConfig(
searchText: freezed == searchText ? _self.searchText : searchText // ignore: cast_nullable_to_non_nullable
as String?,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,after: freezed == after ? _self.after : after // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
