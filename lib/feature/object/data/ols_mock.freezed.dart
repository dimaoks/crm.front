// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ols_mock.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OlsMock {

 int get id; String get name; bool get create; bool get read; bool get update; bool get delete; bool get modifyAll; bool get viewAll;
/// Create a copy of OlsMock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OlsMockCopyWith<OlsMock> get copyWith => _$OlsMockCopyWithImpl<OlsMock>(this as OlsMock, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OlsMock&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.create, create) || other.create == create)&&(identical(other.read, read) || other.read == read)&&(identical(other.update, update) || other.update == update)&&(identical(other.delete, delete) || other.delete == delete)&&(identical(other.modifyAll, modifyAll) || other.modifyAll == modifyAll)&&(identical(other.viewAll, viewAll) || other.viewAll == viewAll));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,create,read,update,delete,modifyAll,viewAll);

@override
String toString() {
  return 'OlsMock(id: $id, name: $name, create: $create, read: $read, update: $update, delete: $delete, modifyAll: $modifyAll, viewAll: $viewAll)';
}


}

/// @nodoc
abstract mixin class $OlsMockCopyWith<$Res>  {
  factory $OlsMockCopyWith(OlsMock value, $Res Function(OlsMock) _then) = _$OlsMockCopyWithImpl;
@useResult
$Res call({
 int id, String name, bool create, bool read, bool update, bool delete, bool modifyAll, bool viewAll
});




}
/// @nodoc
class _$OlsMockCopyWithImpl<$Res>
    implements $OlsMockCopyWith<$Res> {
  _$OlsMockCopyWithImpl(this._self, this._then);

  final OlsMock _self;
  final $Res Function(OlsMock) _then;

/// Create a copy of OlsMock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? create = null,Object? read = null,Object? update = null,Object? delete = null,Object? modifyAll = null,Object? viewAll = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,create: null == create ? _self.create : create // ignore: cast_nullable_to_non_nullable
as bool,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,update: null == update ? _self.update : update // ignore: cast_nullable_to_non_nullable
as bool,delete: null == delete ? _self.delete : delete // ignore: cast_nullable_to_non_nullable
as bool,modifyAll: null == modifyAll ? _self.modifyAll : modifyAll // ignore: cast_nullable_to_non_nullable
as bool,viewAll: null == viewAll ? _self.viewAll : viewAll // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OlsMock].
extension OlsMockPatterns on OlsMock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OlsMock value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OlsMock() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OlsMock value)  $default,){
final _that = this;
switch (_that) {
case _OlsMock():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OlsMock value)?  $default,){
final _that = this;
switch (_that) {
case _OlsMock() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  bool create,  bool read,  bool update,  bool delete,  bool modifyAll,  bool viewAll)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OlsMock() when $default != null:
return $default(_that.id,_that.name,_that.create,_that.read,_that.update,_that.delete,_that.modifyAll,_that.viewAll);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  bool create,  bool read,  bool update,  bool delete,  bool modifyAll,  bool viewAll)  $default,) {final _that = this;
switch (_that) {
case _OlsMock():
return $default(_that.id,_that.name,_that.create,_that.read,_that.update,_that.delete,_that.modifyAll,_that.viewAll);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  bool create,  bool read,  bool update,  bool delete,  bool modifyAll,  bool viewAll)?  $default,) {final _that = this;
switch (_that) {
case _OlsMock() when $default != null:
return $default(_that.id,_that.name,_that.create,_that.read,_that.update,_that.delete,_that.modifyAll,_that.viewAll);case _:
  return null;

}
}

}

/// @nodoc


class _OlsMock implements OlsMock {
  const _OlsMock({required this.id, required this.name, required this.create, required this.read, required this.update, required this.delete, required this.modifyAll, required this.viewAll});
  

@override final  int id;
@override final  String name;
@override final  bool create;
@override final  bool read;
@override final  bool update;
@override final  bool delete;
@override final  bool modifyAll;
@override final  bool viewAll;

/// Create a copy of OlsMock
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OlsMockCopyWith<_OlsMock> get copyWith => __$OlsMockCopyWithImpl<_OlsMock>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OlsMock&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.create, create) || other.create == create)&&(identical(other.read, read) || other.read == read)&&(identical(other.update, update) || other.update == update)&&(identical(other.delete, delete) || other.delete == delete)&&(identical(other.modifyAll, modifyAll) || other.modifyAll == modifyAll)&&(identical(other.viewAll, viewAll) || other.viewAll == viewAll));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,create,read,update,delete,modifyAll,viewAll);

@override
String toString() {
  return 'OlsMock(id: $id, name: $name, create: $create, read: $read, update: $update, delete: $delete, modifyAll: $modifyAll, viewAll: $viewAll)';
}


}

/// @nodoc
abstract mixin class _$OlsMockCopyWith<$Res> implements $OlsMockCopyWith<$Res> {
  factory _$OlsMockCopyWith(_OlsMock value, $Res Function(_OlsMock) _then) = __$OlsMockCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, bool create, bool read, bool update, bool delete, bool modifyAll, bool viewAll
});




}
/// @nodoc
class __$OlsMockCopyWithImpl<$Res>
    implements _$OlsMockCopyWith<$Res> {
  __$OlsMockCopyWithImpl(this._self, this._then);

  final _OlsMock _self;
  final $Res Function(_OlsMock) _then;

/// Create a copy of OlsMock
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? create = null,Object? read = null,Object? update = null,Object? delete = null,Object? modifyAll = null,Object? viewAll = null,}) {
  return _then(_OlsMock(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,create: null == create ? _self.create : create // ignore: cast_nullable_to_non_nullable
as bool,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,update: null == update ? _self.update : update // ignore: cast_nullable_to_non_nullable
as bool,delete: null == delete ? _self.delete : delete // ignore: cast_nullable_to_non_nullable
as bool,modifyAll: null == modifyAll ? _self.modifyAll : modifyAll // ignore: cast_nullable_to_non_nullable
as bool,viewAll: null == viewAll ? _self.viewAll : viewAll // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
