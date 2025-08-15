// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'picklist.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Picklist {

 String get id; String get name; List<PicklistOption> get options;
/// Create a copy of Picklist
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PicklistCopyWith<Picklist> get copyWith => _$PicklistCopyWithImpl<Picklist>(this as Picklist, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Picklist&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.options, options));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(options));

@override
String toString() {
  return 'Picklist(id: $id, name: $name, options: $options)';
}


}

/// @nodoc
abstract mixin class $PicklistCopyWith<$Res>  {
  factory $PicklistCopyWith(Picklist value, $Res Function(Picklist) _then) = _$PicklistCopyWithImpl;
@useResult
$Res call({
 String id, String name, List<PicklistOption> options
});




}
/// @nodoc
class _$PicklistCopyWithImpl<$Res>
    implements $PicklistCopyWith<$Res> {
  _$PicklistCopyWithImpl(this._self, this._then);

  final Picklist _self;
  final $Res Function(Picklist) _then;

/// Create a copy of Picklist
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? options = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<PicklistOption>,
  ));
}

}


/// Adds pattern-matching-related methods to [Picklist].
extension PicklistPatterns on Picklist {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Picklist value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Picklist() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Picklist value)  $default,){
final _that = this;
switch (_that) {
case _Picklist():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Picklist value)?  $default,){
final _that = this;
switch (_that) {
case _Picklist() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  List<PicklistOption> options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Picklist() when $default != null:
return $default(_that.id,_that.name,_that.options);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  List<PicklistOption> options)  $default,) {final _that = this;
switch (_that) {
case _Picklist():
return $default(_that.id,_that.name,_that.options);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  List<PicklistOption> options)?  $default,) {final _that = this;
switch (_that) {
case _Picklist() when $default != null:
return $default(_that.id,_that.name,_that.options);case _:
  return null;

}
}

}

/// @nodoc


class _Picklist implements Picklist {
  const _Picklist({required this.id, required this.name, required final  List<PicklistOption> options}): _options = options;
  

@override final  String id;
@override final  String name;
 final  List<PicklistOption> _options;
@override List<PicklistOption> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}


/// Create a copy of Picklist
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PicklistCopyWith<_Picklist> get copyWith => __$PicklistCopyWithImpl<_Picklist>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Picklist&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._options, _options));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_options));

@override
String toString() {
  return 'Picklist(id: $id, name: $name, options: $options)';
}


}

/// @nodoc
abstract mixin class _$PicklistCopyWith<$Res> implements $PicklistCopyWith<$Res> {
  factory _$PicklistCopyWith(_Picklist value, $Res Function(_Picklist) _then) = __$PicklistCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, List<PicklistOption> options
});




}
/// @nodoc
class __$PicklistCopyWithImpl<$Res>
    implements _$PicklistCopyWith<$Res> {
  __$PicklistCopyWithImpl(this._self, this._then);

  final _Picklist _self;
  final $Res Function(_Picklist) _then;

/// Create a copy of Picklist
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? options = null,}) {
  return _then(_Picklist(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<PicklistOption>,
  ));
}


}

// dart format on
