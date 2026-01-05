// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'territory_model_creator_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TerritoryModelCreatorEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TerritoryModelCreatorEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TerritoryModelCreatorEvent()';
}


}

/// @nodoc
class $TerritoryModelCreatorEventCopyWith<$Res>  {
$TerritoryModelCreatorEventCopyWith(TerritoryModelCreatorEvent _, $Res Function(TerritoryModelCreatorEvent) __);
}


/// Adds pattern-matching-related methods to [TerritoryModelCreatorEvent].
extension TerritoryModelCreatorEventPatterns on TerritoryModelCreatorEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CreateEvent value)?  create,TResult Function( UpdateEvent value)?  update,TResult Function( UpdateNameEvent value)?  updateName,TResult Function( UpdateApiNameEvent value)?  updateApiName,TResult Function( UpdateStartDateEvent value)?  updateStartDate,TResult Function( UpdateEndDateEvent value)?  updateEndDate,TResult Function( UpdateStatusEvent value)?  updateStatus,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CreateEvent() when create != null:
return create(_that);case UpdateEvent() when update != null:
return update(_that);case UpdateNameEvent() when updateName != null:
return updateName(_that);case UpdateApiNameEvent() when updateApiName != null:
return updateApiName(_that);case UpdateStartDateEvent() when updateStartDate != null:
return updateStartDate(_that);case UpdateEndDateEvent() when updateEndDate != null:
return updateEndDate(_that);case UpdateStatusEvent() when updateStatus != null:
return updateStatus(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CreateEvent value)  create,required TResult Function( UpdateEvent value)  update,required TResult Function( UpdateNameEvent value)  updateName,required TResult Function( UpdateApiNameEvent value)  updateApiName,required TResult Function( UpdateStartDateEvent value)  updateStartDate,required TResult Function( UpdateEndDateEvent value)  updateEndDate,required TResult Function( UpdateStatusEvent value)  updateStatus,}){
final _that = this;
switch (_that) {
case CreateEvent():
return create(_that);case UpdateEvent():
return update(_that);case UpdateNameEvent():
return updateName(_that);case UpdateApiNameEvent():
return updateApiName(_that);case UpdateStartDateEvent():
return updateStartDate(_that);case UpdateEndDateEvent():
return updateEndDate(_that);case UpdateStatusEvent():
return updateStatus(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CreateEvent value)?  create,TResult? Function( UpdateEvent value)?  update,TResult? Function( UpdateNameEvent value)?  updateName,TResult? Function( UpdateApiNameEvent value)?  updateApiName,TResult? Function( UpdateStartDateEvent value)?  updateStartDate,TResult? Function( UpdateEndDateEvent value)?  updateEndDate,TResult? Function( UpdateStatusEvent value)?  updateStatus,}){
final _that = this;
switch (_that) {
case CreateEvent() when create != null:
return create(_that);case UpdateEvent() when update != null:
return update(_that);case UpdateNameEvent() when updateName != null:
return updateName(_that);case UpdateApiNameEvent() when updateApiName != null:
return updateApiName(_that);case UpdateStartDateEvent() when updateStartDate != null:
return updateStartDate(_that);case UpdateEndDateEvent() when updateEndDate != null:
return updateEndDate(_that);case UpdateStatusEvent() when updateStatus != null:
return updateStatus(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  create,TResult Function()?  update,TResult Function( String value)?  updateName,TResult Function( String value)?  updateApiName,TResult Function( DateTime? value)?  updateStartDate,TResult Function( DateTime? value)?  updateEndDate,TResult Function( TerritoryModelStatus value)?  updateStatus,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CreateEvent() when create != null:
return create();case UpdateEvent() when update != null:
return update();case UpdateNameEvent() when updateName != null:
return updateName(_that.value);case UpdateApiNameEvent() when updateApiName != null:
return updateApiName(_that.value);case UpdateStartDateEvent() when updateStartDate != null:
return updateStartDate(_that.value);case UpdateEndDateEvent() when updateEndDate != null:
return updateEndDate(_that.value);case UpdateStatusEvent() when updateStatus != null:
return updateStatus(_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  create,required TResult Function()  update,required TResult Function( String value)  updateName,required TResult Function( String value)  updateApiName,required TResult Function( DateTime? value)  updateStartDate,required TResult Function( DateTime? value)  updateEndDate,required TResult Function( TerritoryModelStatus value)  updateStatus,}) {final _that = this;
switch (_that) {
case CreateEvent():
return create();case UpdateEvent():
return update();case UpdateNameEvent():
return updateName(_that.value);case UpdateApiNameEvent():
return updateApiName(_that.value);case UpdateStartDateEvent():
return updateStartDate(_that.value);case UpdateEndDateEvent():
return updateEndDate(_that.value);case UpdateStatusEvent():
return updateStatus(_that.value);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  create,TResult? Function()?  update,TResult? Function( String value)?  updateName,TResult? Function( String value)?  updateApiName,TResult? Function( DateTime? value)?  updateStartDate,TResult? Function( DateTime? value)?  updateEndDate,TResult? Function( TerritoryModelStatus value)?  updateStatus,}) {final _that = this;
switch (_that) {
case CreateEvent() when create != null:
return create();case UpdateEvent() when update != null:
return update();case UpdateNameEvent() when updateName != null:
return updateName(_that.value);case UpdateApiNameEvent() when updateApiName != null:
return updateApiName(_that.value);case UpdateStartDateEvent() when updateStartDate != null:
return updateStartDate(_that.value);case UpdateEndDateEvent() when updateEndDate != null:
return updateEndDate(_that.value);case UpdateStatusEvent() when updateStatus != null:
return updateStatus(_that.value);case _:
  return null;

}
}

}

/// @nodoc


class CreateEvent implements TerritoryModelCreatorEvent {
  const CreateEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TerritoryModelCreatorEvent.create()';
}


}




/// @nodoc


class UpdateEvent implements TerritoryModelCreatorEvent {
  const UpdateEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TerritoryModelCreatorEvent.update()';
}


}




/// @nodoc


class UpdateNameEvent implements TerritoryModelCreatorEvent {
  const UpdateNameEvent(this.value);
  

 final  String value;

/// Create a copy of TerritoryModelCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateNameEventCopyWith<UpdateNameEvent> get copyWith => _$UpdateNameEventCopyWithImpl<UpdateNameEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateNameEvent&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'TerritoryModelCreatorEvent.updateName(value: $value)';
}


}

/// @nodoc
abstract mixin class $UpdateNameEventCopyWith<$Res> implements $TerritoryModelCreatorEventCopyWith<$Res> {
  factory $UpdateNameEventCopyWith(UpdateNameEvent value, $Res Function(UpdateNameEvent) _then) = _$UpdateNameEventCopyWithImpl;
@useResult
$Res call({
 String value
});




}
/// @nodoc
class _$UpdateNameEventCopyWithImpl<$Res>
    implements $UpdateNameEventCopyWith<$Res> {
  _$UpdateNameEventCopyWithImpl(this._self, this._then);

  final UpdateNameEvent _self;
  final $Res Function(UpdateNameEvent) _then;

/// Create a copy of TerritoryModelCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(UpdateNameEvent(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateApiNameEvent implements TerritoryModelCreatorEvent {
  const UpdateApiNameEvent(this.value);
  

 final  String value;

/// Create a copy of TerritoryModelCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateApiNameEventCopyWith<UpdateApiNameEvent> get copyWith => _$UpdateApiNameEventCopyWithImpl<UpdateApiNameEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateApiNameEvent&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'TerritoryModelCreatorEvent.updateApiName(value: $value)';
}


}

/// @nodoc
abstract mixin class $UpdateApiNameEventCopyWith<$Res> implements $TerritoryModelCreatorEventCopyWith<$Res> {
  factory $UpdateApiNameEventCopyWith(UpdateApiNameEvent value, $Res Function(UpdateApiNameEvent) _then) = _$UpdateApiNameEventCopyWithImpl;
@useResult
$Res call({
 String value
});




}
/// @nodoc
class _$UpdateApiNameEventCopyWithImpl<$Res>
    implements $UpdateApiNameEventCopyWith<$Res> {
  _$UpdateApiNameEventCopyWithImpl(this._self, this._then);

  final UpdateApiNameEvent _self;
  final $Res Function(UpdateApiNameEvent) _then;

/// Create a copy of TerritoryModelCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(UpdateApiNameEvent(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateStartDateEvent implements TerritoryModelCreatorEvent {
  const UpdateStartDateEvent(this.value);
  

 final  DateTime? value;

/// Create a copy of TerritoryModelCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateStartDateEventCopyWith<UpdateStartDateEvent> get copyWith => _$UpdateStartDateEventCopyWithImpl<UpdateStartDateEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateStartDateEvent&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'TerritoryModelCreatorEvent.updateStartDate(value: $value)';
}


}

/// @nodoc
abstract mixin class $UpdateStartDateEventCopyWith<$Res> implements $TerritoryModelCreatorEventCopyWith<$Res> {
  factory $UpdateStartDateEventCopyWith(UpdateStartDateEvent value, $Res Function(UpdateStartDateEvent) _then) = _$UpdateStartDateEventCopyWithImpl;
@useResult
$Res call({
 DateTime? value
});




}
/// @nodoc
class _$UpdateStartDateEventCopyWithImpl<$Res>
    implements $UpdateStartDateEventCopyWith<$Res> {
  _$UpdateStartDateEventCopyWithImpl(this._self, this._then);

  final UpdateStartDateEvent _self;
  final $Res Function(UpdateStartDateEvent) _then;

/// Create a copy of TerritoryModelCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = freezed,}) {
  return _then(UpdateStartDateEvent(
freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class UpdateEndDateEvent implements TerritoryModelCreatorEvent {
  const UpdateEndDateEvent(this.value);
  

 final  DateTime? value;

/// Create a copy of TerritoryModelCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateEndDateEventCopyWith<UpdateEndDateEvent> get copyWith => _$UpdateEndDateEventCopyWithImpl<UpdateEndDateEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateEndDateEvent&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'TerritoryModelCreatorEvent.updateEndDate(value: $value)';
}


}

/// @nodoc
abstract mixin class $UpdateEndDateEventCopyWith<$Res> implements $TerritoryModelCreatorEventCopyWith<$Res> {
  factory $UpdateEndDateEventCopyWith(UpdateEndDateEvent value, $Res Function(UpdateEndDateEvent) _then) = _$UpdateEndDateEventCopyWithImpl;
@useResult
$Res call({
 DateTime? value
});




}
/// @nodoc
class _$UpdateEndDateEventCopyWithImpl<$Res>
    implements $UpdateEndDateEventCopyWith<$Res> {
  _$UpdateEndDateEventCopyWithImpl(this._self, this._then);

  final UpdateEndDateEvent _self;
  final $Res Function(UpdateEndDateEvent) _then;

/// Create a copy of TerritoryModelCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = freezed,}) {
  return _then(UpdateEndDateEvent(
freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class UpdateStatusEvent implements TerritoryModelCreatorEvent {
  const UpdateStatusEvent(this.value);
  

 final  TerritoryModelStatus value;

/// Create a copy of TerritoryModelCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateStatusEventCopyWith<UpdateStatusEvent> get copyWith => _$UpdateStatusEventCopyWithImpl<UpdateStatusEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateStatusEvent&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'TerritoryModelCreatorEvent.updateStatus(value: $value)';
}


}

/// @nodoc
abstract mixin class $UpdateStatusEventCopyWith<$Res> implements $TerritoryModelCreatorEventCopyWith<$Res> {
  factory $UpdateStatusEventCopyWith(UpdateStatusEvent value, $Res Function(UpdateStatusEvent) _then) = _$UpdateStatusEventCopyWithImpl;
@useResult
$Res call({
 TerritoryModelStatus value
});




}
/// @nodoc
class _$UpdateStatusEventCopyWithImpl<$Res>
    implements $UpdateStatusEventCopyWith<$Res> {
  _$UpdateStatusEventCopyWithImpl(this._self, this._then);

  final UpdateStatusEvent _self;
  final $Res Function(UpdateStatusEvent) _then;

/// Create a copy of TerritoryModelCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(UpdateStatusEvent(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as TerritoryModelStatus,
  ));
}


}

// dart format on
