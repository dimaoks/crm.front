// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'permission_sets_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PermissionSetsResponse {

 List<PermissionSetDto> get data;
/// Create a copy of PermissionSetsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PermissionSetsResponseCopyWith<PermissionSetsResponse> get copyWith => _$PermissionSetsResponseCopyWithImpl<PermissionSetsResponse>(this as PermissionSetsResponse, _$identity);

  /// Serializes this PermissionSetsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PermissionSetsResponse&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'PermissionSetsResponse(data: $data)';
}


}

/// @nodoc
abstract mixin class $PermissionSetsResponseCopyWith<$Res>  {
  factory $PermissionSetsResponseCopyWith(PermissionSetsResponse value, $Res Function(PermissionSetsResponse) _then) = _$PermissionSetsResponseCopyWithImpl;
@useResult
$Res call({
 List<PermissionSetDto> data
});




}
/// @nodoc
class _$PermissionSetsResponseCopyWithImpl<$Res>
    implements $PermissionSetsResponseCopyWith<$Res> {
  _$PermissionSetsResponseCopyWithImpl(this._self, this._then);

  final PermissionSetsResponse _self;
  final $Res Function(PermissionSetsResponse) _then;

/// Create a copy of PermissionSetsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,}) {
  return _then(_self.copyWith(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<PermissionSetDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [PermissionSetsResponse].
extension PermissionSetsResponsePatterns on PermissionSetsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PermissionSetsResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PermissionSetsResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PermissionSetsResponse value)  $default,){
final _that = this;
switch (_that) {
case _PermissionSetsResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PermissionSetsResponse value)?  $default,){
final _that = this;
switch (_that) {
case _PermissionSetsResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PermissionSetDto> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PermissionSetsResponse() when $default != null:
return $default(_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PermissionSetDto> data)  $default,) {final _that = this;
switch (_that) {
case _PermissionSetsResponse():
return $default(_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PermissionSetDto> data)?  $default,) {final _that = this;
switch (_that) {
case _PermissionSetsResponse() when $default != null:
return $default(_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PermissionSetsResponse implements PermissionSetsResponse {
  const _PermissionSetsResponse({required final  List<PermissionSetDto> data}): _data = data;
  factory _PermissionSetsResponse.fromJson(Map<String, dynamic> json) => _$PermissionSetsResponseFromJson(json);

 final  List<PermissionSetDto> _data;
@override List<PermissionSetDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of PermissionSetsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PermissionSetsResponseCopyWith<_PermissionSetsResponse> get copyWith => __$PermissionSetsResponseCopyWithImpl<_PermissionSetsResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PermissionSetsResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PermissionSetsResponse&&const DeepCollectionEquality().equals(other._data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'PermissionSetsResponse(data: $data)';
}


}

/// @nodoc
abstract mixin class _$PermissionSetsResponseCopyWith<$Res> implements $PermissionSetsResponseCopyWith<$Res> {
  factory _$PermissionSetsResponseCopyWith(_PermissionSetsResponse value, $Res Function(_PermissionSetsResponse) _then) = __$PermissionSetsResponseCopyWithImpl;
@override @useResult
$Res call({
 List<PermissionSetDto> data
});




}
/// @nodoc
class __$PermissionSetsResponseCopyWithImpl<$Res>
    implements _$PermissionSetsResponseCopyWith<$Res> {
  __$PermissionSetsResponseCopyWithImpl(this._self, this._then);

  final _PermissionSetsResponse _self;
  final $Res Function(_PermissionSetsResponse) _then;

/// Create a copy of PermissionSetsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_PermissionSetsResponse(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<PermissionSetDto>,
  ));
}


}

// dart format on
