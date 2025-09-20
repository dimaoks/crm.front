// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'picklist_option_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PicklistOptionDto {

 String get label;@JsonKey(name: 'api_name') String get apiName;@JsonKey(name: 'is_default') bool get isDefault;
/// Create a copy of PicklistOptionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PicklistOptionDtoCopyWith<PicklistOptionDto> get copyWith => _$PicklistOptionDtoCopyWithImpl<PicklistOptionDto>(this as PicklistOptionDto, _$identity);

  /// Serializes this PicklistOptionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PicklistOptionDto&&(identical(other.label, label) || other.label == label)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,apiName,isDefault);

@override
String toString() {
  return 'PicklistOptionDto(label: $label, apiName: $apiName, isDefault: $isDefault)';
}


}

/// @nodoc
abstract mixin class $PicklistOptionDtoCopyWith<$Res>  {
  factory $PicklistOptionDtoCopyWith(PicklistOptionDto value, $Res Function(PicklistOptionDto) _then) = _$PicklistOptionDtoCopyWithImpl;
@useResult
$Res call({
 String label,@JsonKey(name: 'api_name') String apiName,@JsonKey(name: 'is_default') bool isDefault
});




}
/// @nodoc
class _$PicklistOptionDtoCopyWithImpl<$Res>
    implements $PicklistOptionDtoCopyWith<$Res> {
  _$PicklistOptionDtoCopyWithImpl(this._self, this._then);

  final PicklistOptionDto _self;
  final $Res Function(PicklistOptionDto) _then;

/// Create a copy of PicklistOptionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? apiName = null,Object? isDefault = null,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PicklistOptionDto].
extension PicklistOptionDtoPatterns on PicklistOptionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PicklistOptionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PicklistOptionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PicklistOptionDto value)  $default,){
final _that = this;
switch (_that) {
case _PicklistOptionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PicklistOptionDto value)?  $default,){
final _that = this;
switch (_that) {
case _PicklistOptionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label, @JsonKey(name: 'api_name')  String apiName, @JsonKey(name: 'is_default')  bool isDefault)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PicklistOptionDto() when $default != null:
return $default(_that.label,_that.apiName,_that.isDefault);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label, @JsonKey(name: 'api_name')  String apiName, @JsonKey(name: 'is_default')  bool isDefault)  $default,) {final _that = this;
switch (_that) {
case _PicklistOptionDto():
return $default(_that.label,_that.apiName,_that.isDefault);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label, @JsonKey(name: 'api_name')  String apiName, @JsonKey(name: 'is_default')  bool isDefault)?  $default,) {final _that = this;
switch (_that) {
case _PicklistOptionDto() when $default != null:
return $default(_that.label,_that.apiName,_that.isDefault);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PicklistOptionDto implements PicklistOptionDto {
  const _PicklistOptionDto({required this.label, @JsonKey(name: 'api_name') required this.apiName, @JsonKey(name: 'is_default') required this.isDefault});
  factory _PicklistOptionDto.fromJson(Map<String, dynamic> json) => _$PicklistOptionDtoFromJson(json);

@override final  String label;
@override@JsonKey(name: 'api_name') final  String apiName;
@override@JsonKey(name: 'is_default') final  bool isDefault;

/// Create a copy of PicklistOptionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PicklistOptionDtoCopyWith<_PicklistOptionDto> get copyWith => __$PicklistOptionDtoCopyWithImpl<_PicklistOptionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PicklistOptionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PicklistOptionDto&&(identical(other.label, label) || other.label == label)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,apiName,isDefault);

@override
String toString() {
  return 'PicklistOptionDto(label: $label, apiName: $apiName, isDefault: $isDefault)';
}


}

/// @nodoc
abstract mixin class _$PicklistOptionDtoCopyWith<$Res> implements $PicklistOptionDtoCopyWith<$Res> {
  factory _$PicklistOptionDtoCopyWith(_PicklistOptionDto value, $Res Function(_PicklistOptionDto) _then) = __$PicklistOptionDtoCopyWithImpl;
@override @useResult
$Res call({
 String label,@JsonKey(name: 'api_name') String apiName,@JsonKey(name: 'is_default') bool isDefault
});




}
/// @nodoc
class __$PicklistOptionDtoCopyWithImpl<$Res>
    implements _$PicklistOptionDtoCopyWith<$Res> {
  __$PicklistOptionDtoCopyWithImpl(this._self, this._then);

  final _PicklistOptionDto _self;
  final $Res Function(_PicklistOptionDto) _then;

/// Create a copy of PicklistOptionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? apiName = null,Object? isDefault = null,}) {
  return _then(_PicklistOptionDto(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
