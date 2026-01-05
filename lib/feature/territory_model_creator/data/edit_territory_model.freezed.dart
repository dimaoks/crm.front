// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_territory_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EditTerritoryModel {

 String get apiName; String get name; TerritoryModelStatus get status; DateTime? get dateStart; DateTime? get dateEnd;
/// Create a copy of EditTerritoryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditTerritoryModelCopyWith<EditTerritoryModel> get copyWith => _$EditTerritoryModelCopyWithImpl<EditTerritoryModel>(this as EditTerritoryModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditTerritoryModel&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.name, name) || other.name == name)&&(identical(other.status, status) || other.status == status)&&(identical(other.dateStart, dateStart) || other.dateStart == dateStart)&&(identical(other.dateEnd, dateEnd) || other.dateEnd == dateEnd));
}


@override
int get hashCode => Object.hash(runtimeType,apiName,name,status,dateStart,dateEnd);

@override
String toString() {
  return 'EditTerritoryModel(apiName: $apiName, name: $name, status: $status, dateStart: $dateStart, dateEnd: $dateEnd)';
}


}

/// @nodoc
abstract mixin class $EditTerritoryModelCopyWith<$Res>  {
  factory $EditTerritoryModelCopyWith(EditTerritoryModel value, $Res Function(EditTerritoryModel) _then) = _$EditTerritoryModelCopyWithImpl;
@useResult
$Res call({
 String apiName, String name, TerritoryModelStatus status, DateTime? dateStart, DateTime? dateEnd
});




}
/// @nodoc
class _$EditTerritoryModelCopyWithImpl<$Res>
    implements $EditTerritoryModelCopyWith<$Res> {
  _$EditTerritoryModelCopyWithImpl(this._self, this._then);

  final EditTerritoryModel _self;
  final $Res Function(EditTerritoryModel) _then;

/// Create a copy of EditTerritoryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? apiName = null,Object? name = null,Object? status = null,Object? dateStart = freezed,Object? dateEnd = freezed,}) {
  return _then(_self.copyWith(
apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TerritoryModelStatus,dateStart: freezed == dateStart ? _self.dateStart : dateStart // ignore: cast_nullable_to_non_nullable
as DateTime?,dateEnd: freezed == dateEnd ? _self.dateEnd : dateEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [EditTerritoryModel].
extension EditTerritoryModelPatterns on EditTerritoryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EditTerritoryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EditTerritoryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EditTerritoryModel value)  $default,){
final _that = this;
switch (_that) {
case _EditTerritoryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EditTerritoryModel value)?  $default,){
final _that = this;
switch (_that) {
case _EditTerritoryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String apiName,  String name,  TerritoryModelStatus status,  DateTime? dateStart,  DateTime? dateEnd)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EditTerritoryModel() when $default != null:
return $default(_that.apiName,_that.name,_that.status,_that.dateStart,_that.dateEnd);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String apiName,  String name,  TerritoryModelStatus status,  DateTime? dateStart,  DateTime? dateEnd)  $default,) {final _that = this;
switch (_that) {
case _EditTerritoryModel():
return $default(_that.apiName,_that.name,_that.status,_that.dateStart,_that.dateEnd);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String apiName,  String name,  TerritoryModelStatus status,  DateTime? dateStart,  DateTime? dateEnd)?  $default,) {final _that = this;
switch (_that) {
case _EditTerritoryModel() when $default != null:
return $default(_that.apiName,_that.name,_that.status,_that.dateStart,_that.dateEnd);case _:
  return null;

}
}

}

/// @nodoc


class _EditTerritoryModel implements EditTerritoryModel {
  const _EditTerritoryModel({required this.apiName, required this.name, required this.status, this.dateStart, this.dateEnd});
  

@override final  String apiName;
@override final  String name;
@override final  TerritoryModelStatus status;
@override final  DateTime? dateStart;
@override final  DateTime? dateEnd;

/// Create a copy of EditTerritoryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditTerritoryModelCopyWith<_EditTerritoryModel> get copyWith => __$EditTerritoryModelCopyWithImpl<_EditTerritoryModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EditTerritoryModel&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.name, name) || other.name == name)&&(identical(other.status, status) || other.status == status)&&(identical(other.dateStart, dateStart) || other.dateStart == dateStart)&&(identical(other.dateEnd, dateEnd) || other.dateEnd == dateEnd));
}


@override
int get hashCode => Object.hash(runtimeType,apiName,name,status,dateStart,dateEnd);

@override
String toString() {
  return 'EditTerritoryModel(apiName: $apiName, name: $name, status: $status, dateStart: $dateStart, dateEnd: $dateEnd)';
}


}

/// @nodoc
abstract mixin class _$EditTerritoryModelCopyWith<$Res> implements $EditTerritoryModelCopyWith<$Res> {
  factory _$EditTerritoryModelCopyWith(_EditTerritoryModel value, $Res Function(_EditTerritoryModel) _then) = __$EditTerritoryModelCopyWithImpl;
@override @useResult
$Res call({
 String apiName, String name, TerritoryModelStatus status, DateTime? dateStart, DateTime? dateEnd
});




}
/// @nodoc
class __$EditTerritoryModelCopyWithImpl<$Res>
    implements _$EditTerritoryModelCopyWith<$Res> {
  __$EditTerritoryModelCopyWithImpl(this._self, this._then);

  final _EditTerritoryModel _self;
  final $Res Function(_EditTerritoryModel) _then;

/// Create a copy of EditTerritoryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? apiName = null,Object? name = null,Object? status = null,Object? dateStart = freezed,Object? dateEnd = freezed,}) {
  return _then(_EditTerritoryModel(
apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TerritoryModelStatus,dateStart: freezed == dateStart ? _self.dateStart : dateStart // ignore: cast_nullable_to_non_nullable
as DateTime?,dateEnd: freezed == dateEnd ? _self.dateEnd : dateEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
