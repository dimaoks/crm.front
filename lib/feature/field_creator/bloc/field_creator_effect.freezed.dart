// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'field_creator_effect.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FieldCreatorEffect {

 AppNotification get notification;
/// Create a copy of FieldCreatorEffect
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FieldCreatorEffectCopyWith<FieldCreatorEffect> get copyWith => _$FieldCreatorEffectCopyWithImpl<FieldCreatorEffect>(this as FieldCreatorEffect, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FieldCreatorEffect&&(identical(other.notification, notification) || other.notification == notification));
}


@override
int get hashCode => Object.hash(runtimeType,notification);

@override
String toString() {
  return 'FieldCreatorEffect(notification: $notification)';
}


}

/// @nodoc
abstract mixin class $FieldCreatorEffectCopyWith<$Res>  {
  factory $FieldCreatorEffectCopyWith(FieldCreatorEffect value, $Res Function(FieldCreatorEffect) _then) = _$FieldCreatorEffectCopyWithImpl;
@useResult
$Res call({
 AppNotification notification
});


$AppNotificationCopyWith<$Res> get notification;

}
/// @nodoc
class _$FieldCreatorEffectCopyWithImpl<$Res>
    implements $FieldCreatorEffectCopyWith<$Res> {
  _$FieldCreatorEffectCopyWithImpl(this._self, this._then);

  final FieldCreatorEffect _self;
  final $Res Function(FieldCreatorEffect) _then;

/// Create a copy of FieldCreatorEffect
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notification = null,}) {
  return _then(_self.copyWith(
notification: null == notification ? _self.notification : notification // ignore: cast_nullable_to_non_nullable
as AppNotification,
  ));
}
/// Create a copy of FieldCreatorEffect
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppNotificationCopyWith<$Res> get notification {
  
  return $AppNotificationCopyWith<$Res>(_self.notification, (value) {
    return _then(_self.copyWith(notification: value));
  });
}
}


/// Adds pattern-matching-related methods to [FieldCreatorEffect].
extension FieldCreatorEffectPatterns on FieldCreatorEffect {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ShowNotificationFieldCreatorEffect value)?  showNotification,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ShowNotificationFieldCreatorEffect() when showNotification != null:
return showNotification(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ShowNotificationFieldCreatorEffect value)  showNotification,}){
final _that = this;
switch (_that) {
case ShowNotificationFieldCreatorEffect():
return showNotification(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ShowNotificationFieldCreatorEffect value)?  showNotification,}){
final _that = this;
switch (_that) {
case ShowNotificationFieldCreatorEffect() when showNotification != null:
return showNotification(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AppNotification notification)?  showNotification,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ShowNotificationFieldCreatorEffect() when showNotification != null:
return showNotification(_that.notification);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AppNotification notification)  showNotification,}) {final _that = this;
switch (_that) {
case ShowNotificationFieldCreatorEffect():
return showNotification(_that.notification);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AppNotification notification)?  showNotification,}) {final _that = this;
switch (_that) {
case ShowNotificationFieldCreatorEffect() when showNotification != null:
return showNotification(_that.notification);case _:
  return null;

}
}

}

/// @nodoc


class ShowNotificationFieldCreatorEffect implements FieldCreatorEffect {
  const ShowNotificationFieldCreatorEffect({required this.notification});
  

@override final  AppNotification notification;

/// Create a copy of FieldCreatorEffect
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShowNotificationFieldCreatorEffectCopyWith<ShowNotificationFieldCreatorEffect> get copyWith => _$ShowNotificationFieldCreatorEffectCopyWithImpl<ShowNotificationFieldCreatorEffect>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShowNotificationFieldCreatorEffect&&(identical(other.notification, notification) || other.notification == notification));
}


@override
int get hashCode => Object.hash(runtimeType,notification);

@override
String toString() {
  return 'FieldCreatorEffect.showNotification(notification: $notification)';
}


}

/// @nodoc
abstract mixin class $ShowNotificationFieldCreatorEffectCopyWith<$Res> implements $FieldCreatorEffectCopyWith<$Res> {
  factory $ShowNotificationFieldCreatorEffectCopyWith(ShowNotificationFieldCreatorEffect value, $Res Function(ShowNotificationFieldCreatorEffect) _then) = _$ShowNotificationFieldCreatorEffectCopyWithImpl;
@override @useResult
$Res call({
 AppNotification notification
});


@override $AppNotificationCopyWith<$Res> get notification;

}
/// @nodoc
class _$ShowNotificationFieldCreatorEffectCopyWithImpl<$Res>
    implements $ShowNotificationFieldCreatorEffectCopyWith<$Res> {
  _$ShowNotificationFieldCreatorEffectCopyWithImpl(this._self, this._then);

  final ShowNotificationFieldCreatorEffect _self;
  final $Res Function(ShowNotificationFieldCreatorEffect) _then;

/// Create a copy of FieldCreatorEffect
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notification = null,}) {
  return _then(ShowNotificationFieldCreatorEffect(
notification: null == notification ? _self.notification : notification // ignore: cast_nullable_to_non_nullable
as AppNotification,
  ));
}

/// Create a copy of FieldCreatorEffect
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppNotificationCopyWith<$Res> get notification {
  
  return $AppNotificationCopyWith<$Res>(_self.notification, (value) {
    return _then(_self.copyWith(notification: value));
  });
}
}

// dart format on
