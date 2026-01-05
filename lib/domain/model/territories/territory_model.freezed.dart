// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'territory_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TerritoryModel {

 String get apiName; String get name; DateTime get dateStart; DateTime get dateEnd; DateTime get createdAt; TerritoryModelStatus get status;
/// Create a copy of TerritoryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TerritoryModelCopyWith<TerritoryModel> get copyWith => _$TerritoryModelCopyWithImpl<TerritoryModel>(this as TerritoryModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TerritoryModel&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.name, name) || other.name == name)&&(identical(other.dateStart, dateStart) || other.dateStart == dateStart)&&(identical(other.dateEnd, dateEnd) || other.dateEnd == dateEnd)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,apiName,name,dateStart,dateEnd,createdAt,status);

@override
String toString() {
  return 'TerritoryModel(apiName: $apiName, name: $name, dateStart: $dateStart, dateEnd: $dateEnd, createdAt: $createdAt, status: $status)';
}


}

/// @nodoc
abstract mixin class $TerritoryModelCopyWith<$Res>  {
  factory $TerritoryModelCopyWith(TerritoryModel value, $Res Function(TerritoryModel) _then) = _$TerritoryModelCopyWithImpl;
@useResult
$Res call({
 String apiName, String name, DateTime dateStart, DateTime dateEnd, DateTime createdAt, TerritoryModelStatus status
});




}
/// @nodoc
class _$TerritoryModelCopyWithImpl<$Res>
    implements $TerritoryModelCopyWith<$Res> {
  _$TerritoryModelCopyWithImpl(this._self, this._then);

  final TerritoryModel _self;
  final $Res Function(TerritoryModel) _then;

/// Create a copy of TerritoryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? apiName = null,Object? name = null,Object? dateStart = null,Object? dateEnd = null,Object? createdAt = null,Object? status = null,}) {
  return _then(_self.copyWith(
apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,dateStart: null == dateStart ? _self.dateStart : dateStart // ignore: cast_nullable_to_non_nullable
as DateTime,dateEnd: null == dateEnd ? _self.dateEnd : dateEnd // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TerritoryModelStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [TerritoryModel].
extension TerritoryModelPatterns on TerritoryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TerritoryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TerritoryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TerritoryModel value)  $default,){
final _that = this;
switch (_that) {
case _TerritoryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TerritoryModel value)?  $default,){
final _that = this;
switch (_that) {
case _TerritoryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String apiName,  String name,  DateTime dateStart,  DateTime dateEnd,  DateTime createdAt,  TerritoryModelStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TerritoryModel() when $default != null:
return $default(_that.apiName,_that.name,_that.dateStart,_that.dateEnd,_that.createdAt,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String apiName,  String name,  DateTime dateStart,  DateTime dateEnd,  DateTime createdAt,  TerritoryModelStatus status)  $default,) {final _that = this;
switch (_that) {
case _TerritoryModel():
return $default(_that.apiName,_that.name,_that.dateStart,_that.dateEnd,_that.createdAt,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String apiName,  String name,  DateTime dateStart,  DateTime dateEnd,  DateTime createdAt,  TerritoryModelStatus status)?  $default,) {final _that = this;
switch (_that) {
case _TerritoryModel() when $default != null:
return $default(_that.apiName,_that.name,_that.dateStart,_that.dateEnd,_that.createdAt,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _TerritoryModel implements TerritoryModel {
  const _TerritoryModel({required this.apiName, required this.name, required this.dateStart, required this.dateEnd, required this.createdAt, required this.status});
  

@override final  String apiName;
@override final  String name;
@override final  DateTime dateStart;
@override final  DateTime dateEnd;
@override final  DateTime createdAt;
@override final  TerritoryModelStatus status;

/// Create a copy of TerritoryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TerritoryModelCopyWith<_TerritoryModel> get copyWith => __$TerritoryModelCopyWithImpl<_TerritoryModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TerritoryModel&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.name, name) || other.name == name)&&(identical(other.dateStart, dateStart) || other.dateStart == dateStart)&&(identical(other.dateEnd, dateEnd) || other.dateEnd == dateEnd)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,apiName,name,dateStart,dateEnd,createdAt,status);

@override
String toString() {
  return 'TerritoryModel(apiName: $apiName, name: $name, dateStart: $dateStart, dateEnd: $dateEnd, createdAt: $createdAt, status: $status)';
}


}

/// @nodoc
abstract mixin class _$TerritoryModelCopyWith<$Res> implements $TerritoryModelCopyWith<$Res> {
  factory _$TerritoryModelCopyWith(_TerritoryModel value, $Res Function(_TerritoryModel) _then) = __$TerritoryModelCopyWithImpl;
@override @useResult
$Res call({
 String apiName, String name, DateTime dateStart, DateTime dateEnd, DateTime createdAt, TerritoryModelStatus status
});




}
/// @nodoc
class __$TerritoryModelCopyWithImpl<$Res>
    implements _$TerritoryModelCopyWith<$Res> {
  __$TerritoryModelCopyWithImpl(this._self, this._then);

  final _TerritoryModel _self;
  final $Res Function(_TerritoryModel) _then;

/// Create a copy of TerritoryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? apiName = null,Object? name = null,Object? dateStart = null,Object? dateEnd = null,Object? createdAt = null,Object? status = null,}) {
  return _then(_TerritoryModel(
apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,dateStart: null == dateStart ? _self.dateStart : dateStart // ignore: cast_nullable_to_non_nullable
as DateTime,dateEnd: null == dateEnd ? _self.dateEnd : dateEnd // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TerritoryModelStatus,
  ));
}


}

// dart format on
