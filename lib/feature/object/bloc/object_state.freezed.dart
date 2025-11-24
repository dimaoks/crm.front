// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'object_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ObjectState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObjectState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ObjectState()';
}


}

/// @nodoc
class $ObjectStateCopyWith<$Res>  {
$ObjectStateCopyWith(ObjectState _, $Res Function(ObjectState) __);
}


/// Adds pattern-matching-related methods to [ObjectState].
extension ObjectStatePatterns on ObjectState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadingObjectState value)?  loading,TResult Function( LoadedObjectState value)?  loaded,TResult Function( ErrorObjectState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadingObjectState() when loading != null:
return loading(_that);case LoadedObjectState() when loaded != null:
return loaded(_that);case ErrorObjectState() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadingObjectState value)  loading,required TResult Function( LoadedObjectState value)  loaded,required TResult Function( ErrorObjectState value)  error,}){
final _that = this;
switch (_that) {
case LoadingObjectState():
return loading(_that);case LoadedObjectState():
return loaded(_that);case ErrorObjectState():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadingObjectState value)?  loading,TResult? Function( LoadedObjectState value)?  loaded,TResult? Function( ErrorObjectState value)?  error,}){
final _that = this;
switch (_that) {
case LoadingObjectState() when loading != null:
return loading(_that);case LoadedObjectState() when loaded != null:
return loaded(_that);case ErrorObjectState() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( ModificationDecorator<ObjectMetadata, ObjectSettingsKeys, bool> object,  ObjectMenuItem selectedMenuItem,  Set<ObjectMenuItem> allowedMenuItems,  FieldMetadata? selectedField)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadingObjectState() when loading != null:
return loading();case LoadedObjectState() when loaded != null:
return loaded(_that.object,_that.selectedMenuItem,_that.allowedMenuItems,_that.selectedField);case ErrorObjectState() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( ModificationDecorator<ObjectMetadata, ObjectSettingsKeys, bool> object,  ObjectMenuItem selectedMenuItem,  Set<ObjectMenuItem> allowedMenuItems,  FieldMetadata? selectedField)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case LoadingObjectState():
return loading();case LoadedObjectState():
return loaded(_that.object,_that.selectedMenuItem,_that.allowedMenuItems,_that.selectedField);case ErrorObjectState():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( ModificationDecorator<ObjectMetadata, ObjectSettingsKeys, bool> object,  ObjectMenuItem selectedMenuItem,  Set<ObjectMenuItem> allowedMenuItems,  FieldMetadata? selectedField)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case LoadingObjectState() when loading != null:
return loading();case LoadedObjectState() when loaded != null:
return loaded(_that.object,_that.selectedMenuItem,_that.allowedMenuItems,_that.selectedField);case ErrorObjectState() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class LoadingObjectState implements ObjectState {
  const LoadingObjectState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingObjectState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ObjectState.loading()';
}


}




/// @nodoc


class LoadedObjectState implements ObjectState {
  const LoadedObjectState({required this.object, this.selectedMenuItem = ObjectMenuItem.field, final  Set<ObjectMenuItem> allowedMenuItems = const {...ObjectMenuItem.values}, this.selectedField}): _allowedMenuItems = allowedMenuItems;
  

 final  ModificationDecorator<ObjectMetadata, ObjectSettingsKeys, bool> object;
@JsonKey() final  ObjectMenuItem selectedMenuItem;
 final  Set<ObjectMenuItem> _allowedMenuItems;
@JsonKey() Set<ObjectMenuItem> get allowedMenuItems {
  if (_allowedMenuItems is EqualUnmodifiableSetView) return _allowedMenuItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_allowedMenuItems);
}

 final  FieldMetadata? selectedField;

/// Create a copy of ObjectState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedObjectStateCopyWith<LoadedObjectState> get copyWith => _$LoadedObjectStateCopyWithImpl<LoadedObjectState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedObjectState&&(identical(other.object, object) || other.object == object)&&(identical(other.selectedMenuItem, selectedMenuItem) || other.selectedMenuItem == selectedMenuItem)&&const DeepCollectionEquality().equals(other._allowedMenuItems, _allowedMenuItems)&&(identical(other.selectedField, selectedField) || other.selectedField == selectedField));
}


@override
int get hashCode => Object.hash(runtimeType,object,selectedMenuItem,const DeepCollectionEquality().hash(_allowedMenuItems),selectedField);

@override
String toString() {
  return 'ObjectState.loaded(object: $object, selectedMenuItem: $selectedMenuItem, allowedMenuItems: $allowedMenuItems, selectedField: $selectedField)';
}


}

/// @nodoc
abstract mixin class $LoadedObjectStateCopyWith<$Res> implements $ObjectStateCopyWith<$Res> {
  factory $LoadedObjectStateCopyWith(LoadedObjectState value, $Res Function(LoadedObjectState) _then) = _$LoadedObjectStateCopyWithImpl;
@useResult
$Res call({
 ModificationDecorator<ObjectMetadata, ObjectSettingsKeys, bool> object, ObjectMenuItem selectedMenuItem, Set<ObjectMenuItem> allowedMenuItems, FieldMetadata? selectedField
});


$ModificationDecoratorCopyWith<ObjectMetadata, ObjectSettingsKeys, bool, $Res> get object;$FieldMetadataCopyWith<$Res>? get selectedField;

}
/// @nodoc
class _$LoadedObjectStateCopyWithImpl<$Res>
    implements $LoadedObjectStateCopyWith<$Res> {
  _$LoadedObjectStateCopyWithImpl(this._self, this._then);

  final LoadedObjectState _self;
  final $Res Function(LoadedObjectState) _then;

/// Create a copy of ObjectState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? object = null,Object? selectedMenuItem = null,Object? allowedMenuItems = null,Object? selectedField = freezed,}) {
  return _then(LoadedObjectState(
object: null == object ? _self.object : object // ignore: cast_nullable_to_non_nullable
as ModificationDecorator<ObjectMetadata, ObjectSettingsKeys, bool>,selectedMenuItem: null == selectedMenuItem ? _self.selectedMenuItem : selectedMenuItem // ignore: cast_nullable_to_non_nullable
as ObjectMenuItem,allowedMenuItems: null == allowedMenuItems ? _self._allowedMenuItems : allowedMenuItems // ignore: cast_nullable_to_non_nullable
as Set<ObjectMenuItem>,selectedField: freezed == selectedField ? _self.selectedField : selectedField // ignore: cast_nullable_to_non_nullable
as FieldMetadata?,
  ));
}

/// Create a copy of ObjectState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModificationDecoratorCopyWith<ObjectMetadata, ObjectSettingsKeys, bool, $Res> get object {
  
  return $ModificationDecoratorCopyWith<ObjectMetadata, ObjectSettingsKeys, bool, $Res>(_self.object, (value) {
    return _then(_self.copyWith(object: value));
  });
}/// Create a copy of ObjectState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FieldMetadataCopyWith<$Res>? get selectedField {
    if (_self.selectedField == null) {
    return null;
  }

  return $FieldMetadataCopyWith<$Res>(_self.selectedField!, (value) {
    return _then(_self.copyWith(selectedField: value));
  });
}
}

/// @nodoc


class ErrorObjectState implements ObjectState {
  const ErrorObjectState(this.message);
  

 final  String message;

/// Create a copy of ObjectState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorObjectStateCopyWith<ErrorObjectState> get copyWith => _$ErrorObjectStateCopyWithImpl<ErrorObjectState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorObjectState&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ObjectState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorObjectStateCopyWith<$Res> implements $ObjectStateCopyWith<$Res> {
  factory $ErrorObjectStateCopyWith(ErrorObjectState value, $Res Function(ErrorObjectState) _then) = _$ErrorObjectStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorObjectStateCopyWithImpl<$Res>
    implements $ErrorObjectStateCopyWith<$Res> {
  _$ErrorObjectStateCopyWithImpl(this._self, this._then);

  final ErrorObjectState _self;
  final $Res Function(ErrorObjectState) _then;

/// Create a copy of ObjectState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorObjectState(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
