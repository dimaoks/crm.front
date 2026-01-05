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

 ModificationDecorator<EditTerritoryModel, TerritoryModelKeys, bool> get territoryModel;
/// Create a copy of TerritoryModelCreatorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TerritoryModelCreatorStateCopyWith<TerritoryModelCreatorState> get copyWith => _$TerritoryModelCreatorStateCopyWithImpl<TerritoryModelCreatorState>(this as TerritoryModelCreatorState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TerritoryModelCreatorState&&(identical(other.territoryModel, territoryModel) || other.territoryModel == territoryModel));
}


@override
int get hashCode => Object.hash(runtimeType,territoryModel);

@override
String toString() {
  return 'TerritoryModelCreatorState(territoryModel: $territoryModel)';
}


}

/// @nodoc
abstract mixin class $TerritoryModelCreatorStateCopyWith<$Res>  {
  factory $TerritoryModelCreatorStateCopyWith(TerritoryModelCreatorState value, $Res Function(TerritoryModelCreatorState) _then) = _$TerritoryModelCreatorStateCopyWithImpl;
@useResult
$Res call({
 ModificationDecorator<EditTerritoryModel, TerritoryModelKeys, bool> territoryModel
});


$ModificationDecoratorCopyWith<EditTerritoryModel, TerritoryModelKeys, bool, $Res> get territoryModel;

}
/// @nodoc
class _$TerritoryModelCreatorStateCopyWithImpl<$Res>
    implements $TerritoryModelCreatorStateCopyWith<$Res> {
  _$TerritoryModelCreatorStateCopyWithImpl(this._self, this._then);

  final TerritoryModelCreatorState _self;
  final $Res Function(TerritoryModelCreatorState) _then;

/// Create a copy of TerritoryModelCreatorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? territoryModel = null,}) {
  return _then(_self.copyWith(
territoryModel: null == territoryModel ? _self.territoryModel : territoryModel // ignore: cast_nullable_to_non_nullable
as ModificationDecorator<EditTerritoryModel, TerritoryModelKeys, bool>,
  ));
}
/// Create a copy of TerritoryModelCreatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModificationDecoratorCopyWith<EditTerritoryModel, TerritoryModelKeys, bool, $Res> get territoryModel {
  
  return $ModificationDecoratorCopyWith<EditTerritoryModel, TerritoryModelKeys, bool, $Res>(_self.territoryModel, (value) {
    return _then(_self.copyWith(territoryModel: value));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ModificationDecorator<EditTerritoryModel, TerritoryModelKeys, bool> territoryModel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TerritoryModelCreatorState() when $default != null:
return $default(_that.territoryModel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ModificationDecorator<EditTerritoryModel, TerritoryModelKeys, bool> territoryModel)  $default,) {final _that = this;
switch (_that) {
case _TerritoryModelCreatorState():
return $default(_that.territoryModel);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ModificationDecorator<EditTerritoryModel, TerritoryModelKeys, bool> territoryModel)?  $default,) {final _that = this;
switch (_that) {
case _TerritoryModelCreatorState() when $default != null:
return $default(_that.territoryModel);case _:
  return null;

}
}

}

/// @nodoc


class _TerritoryModelCreatorState implements TerritoryModelCreatorState {
  const _TerritoryModelCreatorState({required this.territoryModel});
  

@override final  ModificationDecorator<EditTerritoryModel, TerritoryModelKeys, bool> territoryModel;

/// Create a copy of TerritoryModelCreatorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TerritoryModelCreatorStateCopyWith<_TerritoryModelCreatorState> get copyWith => __$TerritoryModelCreatorStateCopyWithImpl<_TerritoryModelCreatorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TerritoryModelCreatorState&&(identical(other.territoryModel, territoryModel) || other.territoryModel == territoryModel));
}


@override
int get hashCode => Object.hash(runtimeType,territoryModel);

@override
String toString() {
  return 'TerritoryModelCreatorState(territoryModel: $territoryModel)';
}


}

/// @nodoc
abstract mixin class _$TerritoryModelCreatorStateCopyWith<$Res> implements $TerritoryModelCreatorStateCopyWith<$Res> {
  factory _$TerritoryModelCreatorStateCopyWith(_TerritoryModelCreatorState value, $Res Function(_TerritoryModelCreatorState) _then) = __$TerritoryModelCreatorStateCopyWithImpl;
@override @useResult
$Res call({
 ModificationDecorator<EditTerritoryModel, TerritoryModelKeys, bool> territoryModel
});


@override $ModificationDecoratorCopyWith<EditTerritoryModel, TerritoryModelKeys, bool, $Res> get territoryModel;

}
/// @nodoc
class __$TerritoryModelCreatorStateCopyWithImpl<$Res>
    implements _$TerritoryModelCreatorStateCopyWith<$Res> {
  __$TerritoryModelCreatorStateCopyWithImpl(this._self, this._then);

  final _TerritoryModelCreatorState _self;
  final $Res Function(_TerritoryModelCreatorState) _then;

/// Create a copy of TerritoryModelCreatorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? territoryModel = null,}) {
  return _then(_TerritoryModelCreatorState(
territoryModel: null == territoryModel ? _self.territoryModel : territoryModel // ignore: cast_nullable_to_non_nullable
as ModificationDecorator<EditTerritoryModel, TerritoryModelKeys, bool>,
  ));
}

/// Create a copy of TerritoryModelCreatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModificationDecoratorCopyWith<EditTerritoryModel, TerritoryModelKeys, bool, $Res> get territoryModel {
  
  return $ModificationDecoratorCopyWith<EditTerritoryModel, TerritoryModelKeys, bool, $Res>(_self.territoryModel, (value) {
    return _then(_self.copyWith(territoryModel: value));
  });
}
}

// dart format on
