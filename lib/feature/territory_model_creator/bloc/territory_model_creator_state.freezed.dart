// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'territory_model_creator_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TerritoryModelCreatorState {

 TerritoryModel? get territory; String? get name; String? get apiName; DateTime? get startDate; DateTime? get endDate; bool get isActive;
/// Create a copy of TerritoryModelCreatorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TerritoryModelCreatorStateCopyWith<TerritoryModelCreatorState> get copyWith => _$TerritoryModelCreatorStateCopyWithImpl<TerritoryModelCreatorState>(this as TerritoryModelCreatorState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TerritoryModelCreatorState&&(identical(other.territory, territory) || other.territory == territory)&&(identical(other.name, name) || other.name == name)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}


@override
int get hashCode => Object.hash(runtimeType,territory,name,apiName,startDate,endDate,isActive);

@override
String toString() {
  return 'TerritoryModelCreatorState(territory: $territory, name: $name, apiName: $apiName, startDate: $startDate, endDate: $endDate, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class $TerritoryModelCreatorStateCopyWith<$Res>  {
  factory $TerritoryModelCreatorStateCopyWith(TerritoryModelCreatorState value, $Res Function(TerritoryModelCreatorState) _then) = _$TerritoryModelCreatorStateCopyWithImpl;
@useResult
$Res call({
 TerritoryModel? territory, String? name, String? apiName, DateTime? startDate, DateTime? endDate, bool isActive
});


$TerritoryModelCopyWith<$Res>? get territory;

}
/// @nodoc
class _$TerritoryModelCreatorStateCopyWithImpl<$Res>
    implements $TerritoryModelCreatorStateCopyWith<$Res> {
  _$TerritoryModelCreatorStateCopyWithImpl(this._self, this._then);

  final TerritoryModelCreatorState _self;
  final $Res Function(TerritoryModelCreatorState) _then;

/// Create a copy of TerritoryModelCreatorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? territory = freezed,Object? name = freezed,Object? apiName = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? isActive = null,}) {
  return _then(_self.copyWith(
territory: freezed == territory ? _self.territory : territory // ignore: cast_nullable_to_non_nullable
as TerritoryModel?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,apiName: freezed == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of TerritoryModelCreatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TerritoryModelCopyWith<$Res>? get territory {
    if (_self.territory == null) {
    return null;
  }

  return $TerritoryModelCopyWith<$Res>(_self.territory!, (value) {
    return _then(_self.copyWith(territory: value));
  });
}
}


/// Adds pattern-matching-related methods to [TerritoryModelCreatorState].
extension TerritoryModelCreatorStatePatterns on TerritoryModelCreatorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TerritoryModelCreatorState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TerritoryModelCreatorState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TerritoryModelCreatorState value)  $default,){
final _that = this;
switch (_that) {
case _TerritoryModelCreatorState():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TerritoryModelCreatorState value)?  $default,){
final _that = this;
switch (_that) {
case _TerritoryModelCreatorState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TerritoryModel? territory,  String? name,  String? apiName,  DateTime? startDate,  DateTime? endDate,  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TerritoryModelCreatorState() when $default != null:
return $default(_that.territory,_that.name,_that.apiName,_that.startDate,_that.endDate,_that.isActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TerritoryModel? territory,  String? name,  String? apiName,  DateTime? startDate,  DateTime? endDate,  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _TerritoryModelCreatorState():
return $default(_that.territory,_that.name,_that.apiName,_that.startDate,_that.endDate,_that.isActive);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TerritoryModel? territory,  String? name,  String? apiName,  DateTime? startDate,  DateTime? endDate,  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _TerritoryModelCreatorState() when $default != null:
return $default(_that.territory,_that.name,_that.apiName,_that.startDate,_that.endDate,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc


class _TerritoryModelCreatorState implements TerritoryModelCreatorState {
  const _TerritoryModelCreatorState({this.territory, this.name, this.apiName, this.startDate, this.endDate, this.isActive = false});
  

@override final  TerritoryModel? territory;
@override final  String? name;
@override final  String? apiName;
@override final  DateTime? startDate;
@override final  DateTime? endDate;
@override@JsonKey() final  bool isActive;

/// Create a copy of TerritoryModelCreatorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TerritoryModelCreatorStateCopyWith<_TerritoryModelCreatorState> get copyWith => __$TerritoryModelCreatorStateCopyWithImpl<_TerritoryModelCreatorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TerritoryModelCreatorState&&(identical(other.territory, territory) || other.territory == territory)&&(identical(other.name, name) || other.name == name)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}


@override
int get hashCode => Object.hash(runtimeType,territory,name,apiName,startDate,endDate,isActive);

@override
String toString() {
  return 'TerritoryModelCreatorState(territory: $territory, name: $name, apiName: $apiName, startDate: $startDate, endDate: $endDate, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$TerritoryModelCreatorStateCopyWith<$Res> implements $TerritoryModelCreatorStateCopyWith<$Res> {
  factory _$TerritoryModelCreatorStateCopyWith(_TerritoryModelCreatorState value, $Res Function(_TerritoryModelCreatorState) _then) = __$TerritoryModelCreatorStateCopyWithImpl;
@override @useResult
$Res call({
 TerritoryModel? territory, String? name, String? apiName, DateTime? startDate, DateTime? endDate, bool isActive
});


@override $TerritoryModelCopyWith<$Res>? get territory;

}
/// @nodoc
class __$TerritoryModelCreatorStateCopyWithImpl<$Res>
    implements _$TerritoryModelCreatorStateCopyWith<$Res> {
  __$TerritoryModelCreatorStateCopyWithImpl(this._self, this._then);

  final _TerritoryModelCreatorState _self;
  final $Res Function(_TerritoryModelCreatorState) _then;

/// Create a copy of TerritoryModelCreatorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? territory = freezed,Object? name = freezed,Object? apiName = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? isActive = null,}) {
  return _then(_TerritoryModelCreatorState(
territory: freezed == territory ? _self.territory : territory // ignore: cast_nullable_to_non_nullable
as TerritoryModel?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,apiName: freezed == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of TerritoryModelCreatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TerritoryModelCopyWith<$Res>? get territory {
    if (_self.territory == null) {
    return null;
  }

  return $TerritoryModelCopyWith<$Res>(_self.territory!, (value) {
    return _then(_self.copyWith(territory: value));
  });
}
}

// dart format on
