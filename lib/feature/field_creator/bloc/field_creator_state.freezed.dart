// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'field_creator_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FieldCreatorState {

 List<FieldSubtype> get fieldTypes; FieldCreatorStep get step; List<PermissionSet> get permissions; List<PermissionSet> get filteredPermissions;
/// Create a copy of FieldCreatorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FieldCreatorStateCopyWith<FieldCreatorState> get copyWith => _$FieldCreatorStateCopyWithImpl<FieldCreatorState>(this as FieldCreatorState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FieldCreatorState&&const DeepCollectionEquality().equals(other.fieldTypes, fieldTypes)&&(identical(other.step, step) || other.step == step)&&const DeepCollectionEquality().equals(other.permissions, permissions)&&const DeepCollectionEquality().equals(other.filteredPermissions, filteredPermissions));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(fieldTypes),step,const DeepCollectionEquality().hash(permissions),const DeepCollectionEquality().hash(filteredPermissions));

@override
String toString() {
  return 'FieldCreatorState(fieldTypes: $fieldTypes, step: $step, permissions: $permissions, filteredPermissions: $filteredPermissions)';
}


}

/// @nodoc
abstract mixin class $FieldCreatorStateCopyWith<$Res>  {
  factory $FieldCreatorStateCopyWith(FieldCreatorState value, $Res Function(FieldCreatorState) _then) = _$FieldCreatorStateCopyWithImpl;
@useResult
$Res call({
 List<FieldSubtype> fieldTypes, FieldCreatorStep step, List<PermissionSet> permissions, List<PermissionSet> filteredPermissions
});


$FieldCreatorStepCopyWith<$Res> get step;

}
/// @nodoc
class _$FieldCreatorStateCopyWithImpl<$Res>
    implements $FieldCreatorStateCopyWith<$Res> {
  _$FieldCreatorStateCopyWithImpl(this._self, this._then);

  final FieldCreatorState _self;
  final $Res Function(FieldCreatorState) _then;

/// Create a copy of FieldCreatorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fieldTypes = null,Object? step = null,Object? permissions = null,Object? filteredPermissions = null,}) {
  return _then(_self.copyWith(
fieldTypes: null == fieldTypes ? _self.fieldTypes : fieldTypes // ignore: cast_nullable_to_non_nullable
as List<FieldSubtype>,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as FieldCreatorStep,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<PermissionSet>,filteredPermissions: null == filteredPermissions ? _self.filteredPermissions : filteredPermissions // ignore: cast_nullable_to_non_nullable
as List<PermissionSet>,
  ));
}
/// Create a copy of FieldCreatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FieldCreatorStepCopyWith<$Res> get step {
  
  return $FieldCreatorStepCopyWith<$Res>(_self.step, (value) {
    return _then(_self.copyWith(step: value));
  });
}
}


/// Adds pattern-matching-related methods to [FieldCreatorState].
extension FieldCreatorStatePatterns on FieldCreatorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FieldCreatorState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FieldCreatorState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FieldCreatorState value)  $default,){
final _that = this;
switch (_that) {
case _FieldCreatorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FieldCreatorState value)?  $default,){
final _that = this;
switch (_that) {
case _FieldCreatorState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<FieldSubtype> fieldTypes,  FieldCreatorStep step,  List<PermissionSet> permissions,  List<PermissionSet> filteredPermissions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FieldCreatorState() when $default != null:
return $default(_that.fieldTypes,_that.step,_that.permissions,_that.filteredPermissions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<FieldSubtype> fieldTypes,  FieldCreatorStep step,  List<PermissionSet> permissions,  List<PermissionSet> filteredPermissions)  $default,) {final _that = this;
switch (_that) {
case _FieldCreatorState():
return $default(_that.fieldTypes,_that.step,_that.permissions,_that.filteredPermissions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<FieldSubtype> fieldTypes,  FieldCreatorStep step,  List<PermissionSet> permissions,  List<PermissionSet> filteredPermissions)?  $default,) {final _that = this;
switch (_that) {
case _FieldCreatorState() when $default != null:
return $default(_that.fieldTypes,_that.step,_that.permissions,_that.filteredPermissions);case _:
  return null;

}
}

}

/// @nodoc


class _FieldCreatorState implements FieldCreatorState {
  const _FieldCreatorState({final  List<FieldSubtype> fieldTypes = FieldSubtype.values, this.step = const FieldCreatorStep.selectField(), final  List<PermissionSet> permissions = const <PermissionSet>[], final  List<PermissionSet> filteredPermissions = const <PermissionSet>[]}): _fieldTypes = fieldTypes,_permissions = permissions,_filteredPermissions = filteredPermissions;
  

 final  List<FieldSubtype> _fieldTypes;
@override@JsonKey() List<FieldSubtype> get fieldTypes {
  if (_fieldTypes is EqualUnmodifiableListView) return _fieldTypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fieldTypes);
}

@override@JsonKey() final  FieldCreatorStep step;
 final  List<PermissionSet> _permissions;
@override@JsonKey() List<PermissionSet> get permissions {
  if (_permissions is EqualUnmodifiableListView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_permissions);
}

 final  List<PermissionSet> _filteredPermissions;
@override@JsonKey() List<PermissionSet> get filteredPermissions {
  if (_filteredPermissions is EqualUnmodifiableListView) return _filteredPermissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filteredPermissions);
}


/// Create a copy of FieldCreatorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FieldCreatorStateCopyWith<_FieldCreatorState> get copyWith => __$FieldCreatorStateCopyWithImpl<_FieldCreatorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FieldCreatorState&&const DeepCollectionEquality().equals(other._fieldTypes, _fieldTypes)&&(identical(other.step, step) || other.step == step)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&const DeepCollectionEquality().equals(other._filteredPermissions, _filteredPermissions));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_fieldTypes),step,const DeepCollectionEquality().hash(_permissions),const DeepCollectionEquality().hash(_filteredPermissions));

@override
String toString() {
  return 'FieldCreatorState(fieldTypes: $fieldTypes, step: $step, permissions: $permissions, filteredPermissions: $filteredPermissions)';
}


}

/// @nodoc
abstract mixin class _$FieldCreatorStateCopyWith<$Res> implements $FieldCreatorStateCopyWith<$Res> {
  factory _$FieldCreatorStateCopyWith(_FieldCreatorState value, $Res Function(_FieldCreatorState) _then) = __$FieldCreatorStateCopyWithImpl;
@override @useResult
$Res call({
 List<FieldSubtype> fieldTypes, FieldCreatorStep step, List<PermissionSet> permissions, List<PermissionSet> filteredPermissions
});


@override $FieldCreatorStepCopyWith<$Res> get step;

}
/// @nodoc
class __$FieldCreatorStateCopyWithImpl<$Res>
    implements _$FieldCreatorStateCopyWith<$Res> {
  __$FieldCreatorStateCopyWithImpl(this._self, this._then);

  final _FieldCreatorState _self;
  final $Res Function(_FieldCreatorState) _then;

/// Create a copy of FieldCreatorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fieldTypes = null,Object? step = null,Object? permissions = null,Object? filteredPermissions = null,}) {
  return _then(_FieldCreatorState(
fieldTypes: null == fieldTypes ? _self._fieldTypes : fieldTypes // ignore: cast_nullable_to_non_nullable
as List<FieldSubtype>,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as FieldCreatorStep,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<PermissionSet>,filteredPermissions: null == filteredPermissions ? _self._filteredPermissions : filteredPermissions // ignore: cast_nullable_to_non_nullable
as List<PermissionSet>,
  ));
}

/// Create a copy of FieldCreatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FieldCreatorStepCopyWith<$Res> get step {
  
  return $FieldCreatorStepCopyWith<$Res>(_self.step, (value) {
    return _then(_self.copyWith(step: value));
  });
}
}

// dart format on
