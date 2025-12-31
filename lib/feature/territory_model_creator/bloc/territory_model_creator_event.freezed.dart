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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SaveEvent value)?  save,TResult Function( UpdateNameEvent value)?  updateName,TResult Function( UpdateApiNameEvent value)?  updateApiName,TResult Function( UpdateStartDateEvent value)?  updateStartDate,TResult Function( UpdateEndDateEvent value)?  updateEndDate,TResult Function( UpdateIsActiveEvent value)?  updateIsActive,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SaveEvent() when save != null:
return save(_that);case UpdateNameEvent() when updateName != null:
return updateName(_that);case UpdateApiNameEvent() when updateApiName != null:
return updateApiName(_that);case UpdateStartDateEvent() when updateStartDate != null:
return updateStartDate(_that);case UpdateEndDateEvent() when updateEndDate != null:
return updateEndDate(_that);case UpdateIsActiveEvent() when updateIsActive != null:
return updateIsActive(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SaveEvent value)  save,required TResult Function( UpdateNameEvent value)  updateName,required TResult Function( UpdateApiNameEvent value)  updateApiName,required TResult Function( UpdateStartDateEvent value)  updateStartDate,required TResult Function( UpdateEndDateEvent value)  updateEndDate,required TResult Function( UpdateIsActiveEvent value)  updateIsActive,}){
final _that = this;
switch (_that) {
case SaveEvent():
return save(_that);case UpdateNameEvent():
return updateName(_that);case UpdateApiNameEvent():
return updateApiName(_that);case UpdateStartDateEvent():
return updateStartDate(_that);case UpdateEndDateEvent():
return updateEndDate(_that);case UpdateIsActiveEvent():
return updateIsActive(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SaveEvent value)?  save,TResult? Function( UpdateNameEvent value)?  updateName,TResult? Function( UpdateApiNameEvent value)?  updateApiName,TResult? Function( UpdateStartDateEvent value)?  updateStartDate,TResult? Function( UpdateEndDateEvent value)?  updateEndDate,TResult? Function( UpdateIsActiveEvent value)?  updateIsActive,}){
final _that = this;
switch (_that) {
case SaveEvent() when save != null:
return save(_that);case UpdateNameEvent() when updateName != null:
return updateName(_that);case UpdateApiNameEvent() when updateApiName != null:
return updateApiName(_that);case UpdateStartDateEvent() when updateStartDate != null:
return updateStartDate(_that);case UpdateEndDateEvent() when updateEndDate != null:
return updateEndDate(_that);case UpdateIsActiveEvent() when updateIsActive != null:
return updateIsActive(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  save,TResult Function( String value)?  updateName,TResult Function( String value)?  updateApiName,TResult Function( DateTime value)?  updateStartDate,TResult Function( DateTime value)?  updateEndDate,TResult Function( bool value)?  updateIsActive,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SaveEvent() when save != null:
return save();case UpdateNameEvent() when updateName != null:
return updateName(_that.value);case UpdateApiNameEvent() when updateApiName != null:
return updateApiName(_that.value);case UpdateStartDateEvent() when updateStartDate != null:
return updateStartDate(_that.value);case UpdateEndDateEvent() when updateEndDate != null:
return updateEndDate(_that.value);case UpdateIsActiveEvent() when updateIsActive != null:
return updateIsActive(_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  save,required TResult Function( String value)  updateName,required TResult Function( String value)  updateApiName,required TResult Function( DateTime value)  updateStartDate,required TResult Function( DateTime value)  updateEndDate,required TResult Function( bool value)  updateIsActive,}) {final _that = this;
switch (_that) {
case SaveEvent():
return save();case UpdateNameEvent():
return updateName(_that.value);case UpdateApiNameEvent():
return updateApiName(_that.value);case UpdateStartDateEvent():
return updateStartDate(_that.value);case UpdateEndDateEvent():
return updateEndDate(_that.value);case UpdateIsActiveEvent():
return updateIsActive(_that.value);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  save,TResult? Function( String value)?  updateName,TResult? Function( String value)?  updateApiName,TResult? Function( DateTime value)?  updateStartDate,TResult? Function( DateTime value)?  updateEndDate,TResult? Function( bool value)?  updateIsActive,}) {final _that = this;
switch (_that) {
case SaveEvent() when save != null:
return save();case UpdateNameEvent() when updateName != null:
return updateName(_that.value);case UpdateApiNameEvent() when updateApiName != null:
return updateApiName(_that.value);case UpdateStartDateEvent() when updateStartDate != null:
return updateStartDate(_that.value);case UpdateEndDateEvent() when updateEndDate != null:
return updateEndDate(_that.value);case UpdateIsActiveEvent() when updateIsActive != null:
return updateIsActive(_that.value);case _:
  return null;

}
}

}

/// @nodoc


class SaveEvent implements TerritoryModelCreatorEvent {
  const SaveEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TerritoryModelCreatorEvent.save()';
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
  

 final  DateTime value;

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
 DateTime value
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
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(UpdateStartDateEvent(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class UpdateEndDateEvent implements TerritoryModelCreatorEvent {
  const UpdateEndDateEvent(this.value);
  

 final  DateTime value;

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
 DateTime value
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
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(UpdateEndDateEvent(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class UpdateIsActiveEvent implements TerritoryModelCreatorEvent {
  const UpdateIsActiveEvent(this.value);
  

 final  bool value;

/// Create a copy of TerritoryModelCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateIsActiveEventCopyWith<UpdateIsActiveEvent> get copyWith => _$UpdateIsActiveEventCopyWithImpl<UpdateIsActiveEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateIsActiveEvent&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'TerritoryModelCreatorEvent.updateIsActive(value: $value)';
}


}

/// @nodoc
abstract mixin class $UpdateIsActiveEventCopyWith<$Res> implements $TerritoryModelCreatorEventCopyWith<$Res> {
  factory $UpdateIsActiveEventCopyWith(UpdateIsActiveEvent value, $Res Function(UpdateIsActiveEvent) _then) = _$UpdateIsActiveEventCopyWithImpl;
@useResult
$Res call({
 bool value
});




}
/// @nodoc
class _$UpdateIsActiveEventCopyWithImpl<$Res>
    implements $UpdateIsActiveEventCopyWith<$Res> {
  _$UpdateIsActiveEventCopyWithImpl(this._self, this._then);

  final UpdateIsActiveEvent _self;
  final $Res Function(UpdateIsActiveEvent) _then;

/// Create a copy of TerritoryModelCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(UpdateIsActiveEvent(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
