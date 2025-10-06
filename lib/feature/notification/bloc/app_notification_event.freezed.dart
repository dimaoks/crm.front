// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_notification_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppNotificationEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppNotificationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppNotificationEvent()';
}


}

/// @nodoc
class $AppNotificationEventCopyWith<$Res>  {
$AppNotificationEventCopyWith(AppNotificationEvent _, $Res Function(AppNotificationEvent) __);
}


/// Adds pattern-matching-related methods to [AppNotificationEvent].
extension AppNotificationEventPatterns on AppNotificationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ShowNotification value)?  showNotification,TResult Function( HideNotification value)?  hideNotification,TResult Function( HideAllNotifications value)?  hideAllNotifications,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ShowNotification() when showNotification != null:
return showNotification(_that);case HideNotification() when hideNotification != null:
return hideNotification(_that);case HideAllNotifications() when hideAllNotifications != null:
return hideAllNotifications(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ShowNotification value)  showNotification,required TResult Function( HideNotification value)  hideNotification,required TResult Function( HideAllNotifications value)  hideAllNotifications,}){
final _that = this;
switch (_that) {
case ShowNotification():
return showNotification(_that);case HideNotification():
return hideNotification(_that);case HideAllNotifications():
return hideAllNotifications(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ShowNotification value)?  showNotification,TResult? Function( HideNotification value)?  hideNotification,TResult? Function( HideAllNotifications value)?  hideAllNotifications,}){
final _that = this;
switch (_that) {
case ShowNotification() when showNotification != null:
return showNotification(_that);case HideNotification() when hideNotification != null:
return hideNotification(_that);case HideAllNotifications() when hideAllNotifications != null:
return hideAllNotifications(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AppNotification notification)?  showNotification,TResult Function( String uuid)?  hideNotification,TResult Function()?  hideAllNotifications,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ShowNotification() when showNotification != null:
return showNotification(_that.notification);case HideNotification() when hideNotification != null:
return hideNotification(_that.uuid);case HideAllNotifications() when hideAllNotifications != null:
return hideAllNotifications();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AppNotification notification)  showNotification,required TResult Function( String uuid)  hideNotification,required TResult Function()  hideAllNotifications,}) {final _that = this;
switch (_that) {
case ShowNotification():
return showNotification(_that.notification);case HideNotification():
return hideNotification(_that.uuid);case HideAllNotifications():
return hideAllNotifications();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AppNotification notification)?  showNotification,TResult? Function( String uuid)?  hideNotification,TResult? Function()?  hideAllNotifications,}) {final _that = this;
switch (_that) {
case ShowNotification() when showNotification != null:
return showNotification(_that.notification);case HideNotification() when hideNotification != null:
return hideNotification(_that.uuid);case HideAllNotifications() when hideAllNotifications != null:
return hideAllNotifications();case _:
  return null;

}
}

}

/// @nodoc


class ShowNotification implements AppNotificationEvent {
  const ShowNotification({required this.notification});
  

 final  AppNotification notification;

/// Create a copy of AppNotificationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShowNotificationCopyWith<ShowNotification> get copyWith => _$ShowNotificationCopyWithImpl<ShowNotification>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShowNotification&&(identical(other.notification, notification) || other.notification == notification));
}


@override
int get hashCode => Object.hash(runtimeType,notification);

@override
String toString() {
  return 'AppNotificationEvent.showNotification(notification: $notification)';
}


}

/// @nodoc
abstract mixin class $ShowNotificationCopyWith<$Res> implements $AppNotificationEventCopyWith<$Res> {
  factory $ShowNotificationCopyWith(ShowNotification value, $Res Function(ShowNotification) _then) = _$ShowNotificationCopyWithImpl;
@useResult
$Res call({
 AppNotification notification
});


$AppNotificationCopyWith<$Res> get notification;

}
/// @nodoc
class _$ShowNotificationCopyWithImpl<$Res>
    implements $ShowNotificationCopyWith<$Res> {
  _$ShowNotificationCopyWithImpl(this._self, this._then);

  final ShowNotification _self;
  final $Res Function(ShowNotification) _then;

/// Create a copy of AppNotificationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notification = null,}) {
  return _then(ShowNotification(
notification: null == notification ? _self.notification : notification // ignore: cast_nullable_to_non_nullable
as AppNotification,
  ));
}

/// Create a copy of AppNotificationEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppNotificationCopyWith<$Res> get notification {
  
  return $AppNotificationCopyWith<$Res>(_self.notification, (value) {
    return _then(_self.copyWith(notification: value));
  });
}
}

/// @nodoc


class HideNotification implements AppNotificationEvent {
  const HideNotification({required this.uuid});
  

 final  String uuid;

/// Create a copy of AppNotificationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HideNotificationCopyWith<HideNotification> get copyWith => _$HideNotificationCopyWithImpl<HideNotification>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HideNotification&&(identical(other.uuid, uuid) || other.uuid == uuid));
}


@override
int get hashCode => Object.hash(runtimeType,uuid);

@override
String toString() {
  return 'AppNotificationEvent.hideNotification(uuid: $uuid)';
}


}

/// @nodoc
abstract mixin class $HideNotificationCopyWith<$Res> implements $AppNotificationEventCopyWith<$Res> {
  factory $HideNotificationCopyWith(HideNotification value, $Res Function(HideNotification) _then) = _$HideNotificationCopyWithImpl;
@useResult
$Res call({
 String uuid
});




}
/// @nodoc
class _$HideNotificationCopyWithImpl<$Res>
    implements $HideNotificationCopyWith<$Res> {
  _$HideNotificationCopyWithImpl(this._self, this._then);

  final HideNotification _self;
  final $Res Function(HideNotification) _then;

/// Create a copy of AppNotificationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? uuid = null,}) {
  return _then(HideNotification(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class HideAllNotifications implements AppNotificationEvent {
  const HideAllNotifications();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HideAllNotifications);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppNotificationEvent.hideAllNotifications()';
}


}




// dart format on
