// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_notification.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppNotification {

 String get uuid; String get title; bool get autoDismiss; int? get durationSeconds;
/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppNotificationCopyWith<AppNotification> get copyWith => _$AppNotificationCopyWithImpl<AppNotification>(this as AppNotification, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppNotification&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.title, title) || other.title == title)&&(identical(other.autoDismiss, autoDismiss) || other.autoDismiss == autoDismiss)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds));
}


@override
int get hashCode => Object.hash(runtimeType,uuid,title,autoDismiss,durationSeconds);

@override
String toString() {
  return 'AppNotification(uuid: $uuid, title: $title, autoDismiss: $autoDismiss, durationSeconds: $durationSeconds)';
}


}

/// @nodoc
abstract mixin class $AppNotificationCopyWith<$Res>  {
  factory $AppNotificationCopyWith(AppNotification value, $Res Function(AppNotification) _then) = _$AppNotificationCopyWithImpl;
@useResult
$Res call({
 String uuid, String title, bool autoDismiss, int? durationSeconds
});




}
/// @nodoc
class _$AppNotificationCopyWithImpl<$Res>
    implements $AppNotificationCopyWith<$Res> {
  _$AppNotificationCopyWithImpl(this._self, this._then);

  final AppNotification _self;
  final $Res Function(AppNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = null,Object? title = null,Object? autoDismiss = null,Object? durationSeconds = freezed,}) {
  return _then(_self.copyWith(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,autoDismiss: null == autoDismiss ? _self.autoDismiss : autoDismiss // ignore: cast_nullable_to_non_nullable
as bool,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppNotification].
extension AppNotificationPatterns on AppNotification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadingNotification value)?  loading,TResult Function( WarningNotification value)?  error,TResult Function( ErrorNotification value)?  warning,TResult Function( SuccessNotification value)?  success,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadingNotification() when loading != null:
return loading(_that);case WarningNotification() when error != null:
return error(_that);case ErrorNotification() when warning != null:
return warning(_that);case SuccessNotification() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadingNotification value)  loading,required TResult Function( WarningNotification value)  error,required TResult Function( ErrorNotification value)  warning,required TResult Function( SuccessNotification value)  success,}){
final _that = this;
switch (_that) {
case LoadingNotification():
return loading(_that);case WarningNotification():
return error(_that);case ErrorNotification():
return warning(_that);case SuccessNotification():
return success(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadingNotification value)?  loading,TResult? Function( WarningNotification value)?  error,TResult? Function( ErrorNotification value)?  warning,TResult? Function( SuccessNotification value)?  success,}){
final _that = this;
switch (_that) {
case LoadingNotification() when loading != null:
return loading(_that);case WarningNotification() when error != null:
return error(_that);case ErrorNotification() when warning != null:
return warning(_that);case SuccessNotification() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String uuid,  String title,  bool autoDismiss,  int? durationSeconds)?  loading,TResult Function( String uuid,  String title,  bool autoDismiss,  int? durationSeconds)?  error,TResult Function( String uuid,  String title,  bool autoDismiss,  int? durationSeconds)?  warning,TResult Function( String uuid,  String title,  bool autoDismiss,  int? durationSeconds)?  success,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadingNotification() when loading != null:
return loading(_that.uuid,_that.title,_that.autoDismiss,_that.durationSeconds);case WarningNotification() when error != null:
return error(_that.uuid,_that.title,_that.autoDismiss,_that.durationSeconds);case ErrorNotification() when warning != null:
return warning(_that.uuid,_that.title,_that.autoDismiss,_that.durationSeconds);case SuccessNotification() when success != null:
return success(_that.uuid,_that.title,_that.autoDismiss,_that.durationSeconds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String uuid,  String title,  bool autoDismiss,  int? durationSeconds)  loading,required TResult Function( String uuid,  String title,  bool autoDismiss,  int? durationSeconds)  error,required TResult Function( String uuid,  String title,  bool autoDismiss,  int? durationSeconds)  warning,required TResult Function( String uuid,  String title,  bool autoDismiss,  int? durationSeconds)  success,}) {final _that = this;
switch (_that) {
case LoadingNotification():
return loading(_that.uuid,_that.title,_that.autoDismiss,_that.durationSeconds);case WarningNotification():
return error(_that.uuid,_that.title,_that.autoDismiss,_that.durationSeconds);case ErrorNotification():
return warning(_that.uuid,_that.title,_that.autoDismiss,_that.durationSeconds);case SuccessNotification():
return success(_that.uuid,_that.title,_that.autoDismiss,_that.durationSeconds);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String uuid,  String title,  bool autoDismiss,  int? durationSeconds)?  loading,TResult? Function( String uuid,  String title,  bool autoDismiss,  int? durationSeconds)?  error,TResult? Function( String uuid,  String title,  bool autoDismiss,  int? durationSeconds)?  warning,TResult? Function( String uuid,  String title,  bool autoDismiss,  int? durationSeconds)?  success,}) {final _that = this;
switch (_that) {
case LoadingNotification() when loading != null:
return loading(_that.uuid,_that.title,_that.autoDismiss,_that.durationSeconds);case WarningNotification() when error != null:
return error(_that.uuid,_that.title,_that.autoDismiss,_that.durationSeconds);case ErrorNotification() when warning != null:
return warning(_that.uuid,_that.title,_that.autoDismiss,_that.durationSeconds);case SuccessNotification() when success != null:
return success(_that.uuid,_that.title,_that.autoDismiss,_that.durationSeconds);case _:
  return null;

}
}

}

/// @nodoc


class LoadingNotification extends AppNotification {
  const LoadingNotification({required this.uuid, required this.title, this.autoDismiss = false, this.durationSeconds}): super._();
  

@override final  String uuid;
@override final  String title;
@override@JsonKey() final  bool autoDismiss;
@override final  int? durationSeconds;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadingNotificationCopyWith<LoadingNotification> get copyWith => _$LoadingNotificationCopyWithImpl<LoadingNotification>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingNotification&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.title, title) || other.title == title)&&(identical(other.autoDismiss, autoDismiss) || other.autoDismiss == autoDismiss)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds));
}


@override
int get hashCode => Object.hash(runtimeType,uuid,title,autoDismiss,durationSeconds);

@override
String toString() {
  return 'AppNotification.loading(uuid: $uuid, title: $title, autoDismiss: $autoDismiss, durationSeconds: $durationSeconds)';
}


}

/// @nodoc
abstract mixin class $LoadingNotificationCopyWith<$Res> implements $AppNotificationCopyWith<$Res> {
  factory $LoadingNotificationCopyWith(LoadingNotification value, $Res Function(LoadingNotification) _then) = _$LoadingNotificationCopyWithImpl;
@override @useResult
$Res call({
 String uuid, String title, bool autoDismiss, int? durationSeconds
});




}
/// @nodoc
class _$LoadingNotificationCopyWithImpl<$Res>
    implements $LoadingNotificationCopyWith<$Res> {
  _$LoadingNotificationCopyWithImpl(this._self, this._then);

  final LoadingNotification _self;
  final $Res Function(LoadingNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = null,Object? title = null,Object? autoDismiss = null,Object? durationSeconds = freezed,}) {
  return _then(LoadingNotification(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,autoDismiss: null == autoDismiss ? _self.autoDismiss : autoDismiss // ignore: cast_nullable_to_non_nullable
as bool,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class WarningNotification extends AppNotification {
  const WarningNotification({required this.uuid, required this.title, this.autoDismiss = true, this.durationSeconds}): super._();
  

@override final  String uuid;
@override final  String title;
@override@JsonKey() final  bool autoDismiss;
@override final  int? durationSeconds;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WarningNotificationCopyWith<WarningNotification> get copyWith => _$WarningNotificationCopyWithImpl<WarningNotification>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WarningNotification&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.title, title) || other.title == title)&&(identical(other.autoDismiss, autoDismiss) || other.autoDismiss == autoDismiss)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds));
}


@override
int get hashCode => Object.hash(runtimeType,uuid,title,autoDismiss,durationSeconds);

@override
String toString() {
  return 'AppNotification.error(uuid: $uuid, title: $title, autoDismiss: $autoDismiss, durationSeconds: $durationSeconds)';
}


}

/// @nodoc
abstract mixin class $WarningNotificationCopyWith<$Res> implements $AppNotificationCopyWith<$Res> {
  factory $WarningNotificationCopyWith(WarningNotification value, $Res Function(WarningNotification) _then) = _$WarningNotificationCopyWithImpl;
@override @useResult
$Res call({
 String uuid, String title, bool autoDismiss, int? durationSeconds
});




}
/// @nodoc
class _$WarningNotificationCopyWithImpl<$Res>
    implements $WarningNotificationCopyWith<$Res> {
  _$WarningNotificationCopyWithImpl(this._self, this._then);

  final WarningNotification _self;
  final $Res Function(WarningNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = null,Object? title = null,Object? autoDismiss = null,Object? durationSeconds = freezed,}) {
  return _then(WarningNotification(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,autoDismiss: null == autoDismiss ? _self.autoDismiss : autoDismiss // ignore: cast_nullable_to_non_nullable
as bool,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class ErrorNotification extends AppNotification {
  const ErrorNotification({required this.uuid, required this.title, this.autoDismiss = true, this.durationSeconds}): super._();
  

@override final  String uuid;
@override final  String title;
@override@JsonKey() final  bool autoDismiss;
@override final  int? durationSeconds;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorNotificationCopyWith<ErrorNotification> get copyWith => _$ErrorNotificationCopyWithImpl<ErrorNotification>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorNotification&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.title, title) || other.title == title)&&(identical(other.autoDismiss, autoDismiss) || other.autoDismiss == autoDismiss)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds));
}


@override
int get hashCode => Object.hash(runtimeType,uuid,title,autoDismiss,durationSeconds);

@override
String toString() {
  return 'AppNotification.warning(uuid: $uuid, title: $title, autoDismiss: $autoDismiss, durationSeconds: $durationSeconds)';
}


}

/// @nodoc
abstract mixin class $ErrorNotificationCopyWith<$Res> implements $AppNotificationCopyWith<$Res> {
  factory $ErrorNotificationCopyWith(ErrorNotification value, $Res Function(ErrorNotification) _then) = _$ErrorNotificationCopyWithImpl;
@override @useResult
$Res call({
 String uuid, String title, bool autoDismiss, int? durationSeconds
});




}
/// @nodoc
class _$ErrorNotificationCopyWithImpl<$Res>
    implements $ErrorNotificationCopyWith<$Res> {
  _$ErrorNotificationCopyWithImpl(this._self, this._then);

  final ErrorNotification _self;
  final $Res Function(ErrorNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = null,Object? title = null,Object? autoDismiss = null,Object? durationSeconds = freezed,}) {
  return _then(ErrorNotification(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,autoDismiss: null == autoDismiss ? _self.autoDismiss : autoDismiss // ignore: cast_nullable_to_non_nullable
as bool,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class SuccessNotification extends AppNotification {
  const SuccessNotification({required this.uuid, required this.title, this.autoDismiss = true, this.durationSeconds}): super._();
  

@override final  String uuid;
@override final  String title;
@override@JsonKey() final  bool autoDismiss;
@override final  int? durationSeconds;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessNotificationCopyWith<SuccessNotification> get copyWith => _$SuccessNotificationCopyWithImpl<SuccessNotification>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessNotification&&(identical(other.uuid, uuid) || other.uuid == uuid)&&(identical(other.title, title) || other.title == title)&&(identical(other.autoDismiss, autoDismiss) || other.autoDismiss == autoDismiss)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds));
}


@override
int get hashCode => Object.hash(runtimeType,uuid,title,autoDismiss,durationSeconds);

@override
String toString() {
  return 'AppNotification.success(uuid: $uuid, title: $title, autoDismiss: $autoDismiss, durationSeconds: $durationSeconds)';
}


}

/// @nodoc
abstract mixin class $SuccessNotificationCopyWith<$Res> implements $AppNotificationCopyWith<$Res> {
  factory $SuccessNotificationCopyWith(SuccessNotification value, $Res Function(SuccessNotification) _then) = _$SuccessNotificationCopyWithImpl;
@override @useResult
$Res call({
 String uuid, String title, bool autoDismiss, int? durationSeconds
});




}
/// @nodoc
class _$SuccessNotificationCopyWithImpl<$Res>
    implements $SuccessNotificationCopyWith<$Res> {
  _$SuccessNotificationCopyWithImpl(this._self, this._then);

  final SuccessNotification _self;
  final $Res Function(SuccessNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = null,Object? title = null,Object? autoDismiss = null,Object? durationSeconds = freezed,}) {
  return _then(SuccessNotification(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,autoDismiss: null == autoDismiss ? _self.autoDismiss : autoDismiss // ignore: cast_nullable_to_non_nullable
as bool,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
