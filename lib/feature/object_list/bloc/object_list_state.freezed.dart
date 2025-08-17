// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'object_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ObjectListState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObjectListState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ObjectListState()';
}


}

/// @nodoc
class $ObjectListStateCopyWith<$Res>  {
$ObjectListStateCopyWith(ObjectListState _, $Res Function(ObjectListState) __);
}


/// Adds pattern-matching-related methods to [ObjectListState].
extension ObjectListStatePatterns on ObjectListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadingObjectListState value)?  loading,TResult Function( LoadedObjectListState value)?  loaded,TResult Function( ErrorObjectListState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadingObjectListState() when loading != null:
return loading(_that);case LoadedObjectListState() when loaded != null:
return loaded(_that);case ErrorObjectListState() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadingObjectListState value)  loading,required TResult Function( LoadedObjectListState value)  loaded,required TResult Function( ErrorObjectListState value)  error,}){
final _that = this;
switch (_that) {
case LoadingObjectListState():
return loading(_that);case LoadedObjectListState():
return loaded(_that);case ErrorObjectListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadingObjectListState value)?  loading,TResult? Function( LoadedObjectListState value)?  loaded,TResult? Function( ErrorObjectListState value)?  error,}){
final _that = this;
switch (_that) {
case LoadingObjectListState() when loading != null:
return loading(_that);case LoadedObjectListState() when loaded != null:
return loaded(_that);case ErrorObjectListState() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<ObjectMetadata> objects)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadingObjectListState() when loading != null:
return loading();case LoadedObjectListState() when loaded != null:
return loaded(_that.objects);case ErrorObjectListState() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<ObjectMetadata> objects)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case LoadingObjectListState():
return loading();case LoadedObjectListState():
return loaded(_that.objects);case ErrorObjectListState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<ObjectMetadata> objects)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case LoadingObjectListState() when loading != null:
return loading();case LoadedObjectListState() when loaded != null:
return loaded(_that.objects);case ErrorObjectListState() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class LoadingObjectListState implements ObjectListState {
  const LoadingObjectListState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingObjectListState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ObjectListState.loading()';
}


}




/// @nodoc


class LoadedObjectListState implements ObjectListState {
  const LoadedObjectListState(final  List<ObjectMetadata> objects): _objects = objects;
  

 final  List<ObjectMetadata> _objects;
 List<ObjectMetadata> get objects {
  if (_objects is EqualUnmodifiableListView) return _objects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_objects);
}


/// Create a copy of ObjectListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedObjectListStateCopyWith<LoadedObjectListState> get copyWith => _$LoadedObjectListStateCopyWithImpl<LoadedObjectListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedObjectListState&&const DeepCollectionEquality().equals(other._objects, _objects));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_objects));

@override
String toString() {
  return 'ObjectListState.loaded(objects: $objects)';
}


}

/// @nodoc
abstract mixin class $LoadedObjectListStateCopyWith<$Res> implements $ObjectListStateCopyWith<$Res> {
  factory $LoadedObjectListStateCopyWith(LoadedObjectListState value, $Res Function(LoadedObjectListState) _then) = _$LoadedObjectListStateCopyWithImpl;
@useResult
$Res call({
 List<ObjectMetadata> objects
});




}
/// @nodoc
class _$LoadedObjectListStateCopyWithImpl<$Res>
    implements $LoadedObjectListStateCopyWith<$Res> {
  _$LoadedObjectListStateCopyWithImpl(this._self, this._then);

  final LoadedObjectListState _self;
  final $Res Function(LoadedObjectListState) _then;

/// Create a copy of ObjectListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? objects = null,}) {
  return _then(LoadedObjectListState(
null == objects ? _self._objects : objects // ignore: cast_nullable_to_non_nullable
as List<ObjectMetadata>,
  ));
}


}

/// @nodoc


class ErrorObjectListState implements ObjectListState {
  const ErrorObjectListState(this.message);
  

 final  String message;

/// Create a copy of ObjectListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorObjectListStateCopyWith<ErrorObjectListState> get copyWith => _$ErrorObjectListStateCopyWithImpl<ErrorObjectListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorObjectListState&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ObjectListState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorObjectListStateCopyWith<$Res> implements $ObjectListStateCopyWith<$Res> {
  factory $ErrorObjectListStateCopyWith(ErrorObjectListState value, $Res Function(ErrorObjectListState) _then) = _$ErrorObjectListStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorObjectListStateCopyWithImpl<$Res>
    implements $ErrorObjectListStateCopyWith<$Res> {
  _$ErrorObjectListStateCopyWithImpl(this._self, this._then);

  final ErrorObjectListState _self;
  final $Res Function(ErrorObjectListState) _then;

/// Create a copy of ObjectListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorObjectListState(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
