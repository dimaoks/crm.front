// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'picklist_option.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PicklistOption {

 String get name; String get apiValue; bool get isDefault;
/// Create a copy of PicklistOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PicklistOptionCopyWith<PicklistOption> get copyWith => _$PicklistOptionCopyWithImpl<PicklistOption>(this as PicklistOption, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PicklistOption&&(identical(other.name, name) || other.name == name)&&(identical(other.apiValue, apiValue) || other.apiValue == apiValue)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault));
}


@override
int get hashCode => Object.hash(runtimeType,name,apiValue,isDefault);

@override
String toString() {
  return 'PicklistOption(name: $name, apiValue: $apiValue, isDefault: $isDefault)';
}


}

/// @nodoc
abstract mixin class $PicklistOptionCopyWith<$Res>  {
  factory $PicklistOptionCopyWith(PicklistOption value, $Res Function(PicklistOption) _then) = _$PicklistOptionCopyWithImpl;
@useResult
$Res call({
 String name, String apiValue, bool isDefault
});




}
/// @nodoc
class _$PicklistOptionCopyWithImpl<$Res>
    implements $PicklistOptionCopyWith<$Res> {
  _$PicklistOptionCopyWithImpl(this._self, this._then);

  final PicklistOption _self;
  final $Res Function(PicklistOption) _then;

/// Create a copy of PicklistOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? apiValue = null,Object? isDefault = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,apiValue: null == apiValue ? _self.apiValue : apiValue // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PicklistOption].
extension PicklistOptionPatterns on PicklistOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PicklistOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PicklistOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PicklistOption value)  $default,){
final _that = this;
switch (_that) {
case _PicklistOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PicklistOption value)?  $default,){
final _that = this;
switch (_that) {
case _PicklistOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String apiValue,  bool isDefault)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PicklistOption() when $default != null:
return $default(_that.name,_that.apiValue,_that.isDefault);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String apiValue,  bool isDefault)  $default,) {final _that = this;
switch (_that) {
case _PicklistOption():
return $default(_that.name,_that.apiValue,_that.isDefault);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String apiValue,  bool isDefault)?  $default,) {final _that = this;
switch (_that) {
case _PicklistOption() when $default != null:
return $default(_that.name,_that.apiValue,_that.isDefault);case _:
  return null;

}
}

}

/// @nodoc


class _PicklistOption implements PicklistOption {
  const _PicklistOption({required this.name, required this.apiValue, required this.isDefault});
  

@override final  String name;
@override final  String apiValue;
@override final  bool isDefault;

/// Create a copy of PicklistOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PicklistOptionCopyWith<_PicklistOption> get copyWith => __$PicklistOptionCopyWithImpl<_PicklistOption>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PicklistOption&&(identical(other.name, name) || other.name == name)&&(identical(other.apiValue, apiValue) || other.apiValue == apiValue)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault));
}


@override
int get hashCode => Object.hash(runtimeType,name,apiValue,isDefault);

@override
String toString() {
  return 'PicklistOption(name: $name, apiValue: $apiValue, isDefault: $isDefault)';
}


}

/// @nodoc
abstract mixin class _$PicklistOptionCopyWith<$Res> implements $PicklistOptionCopyWith<$Res> {
  factory _$PicklistOptionCopyWith(_PicklistOption value, $Res Function(_PicklistOption) _then) = __$PicklistOptionCopyWithImpl;
@override @useResult
$Res call({
 String name, String apiValue, bool isDefault
});




}
/// @nodoc
class __$PicklistOptionCopyWithImpl<$Res>
    implements _$PicklistOptionCopyWith<$Res> {
  __$PicklistOptionCopyWithImpl(this._self, this._then);

  final _PicklistOption _self;
  final $Res Function(_PicklistOption) _then;

/// Create a copy of PicklistOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? apiValue = null,Object? isDefault = null,}) {
  return _then(_PicklistOption(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,apiValue: null == apiValue ? _self.apiValue : apiValue // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
