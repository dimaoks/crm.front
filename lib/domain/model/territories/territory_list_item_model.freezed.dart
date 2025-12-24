// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'territory_list_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TerritoryListItemModel {

 String get id; String get name; bool get hasChild; TerritoryListItemModel? get parent; List<TerritoryListItemModel> get items;
/// Create a copy of TerritoryListItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TerritoryListItemModelCopyWith<TerritoryListItemModel> get copyWith => _$TerritoryListItemModelCopyWithImpl<TerritoryListItemModel>(this as TerritoryListItemModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TerritoryListItemModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.hasChild, hasChild) || other.hasChild == hasChild)&&(identical(other.parent, parent) || other.parent == parent)&&const DeepCollectionEquality().equals(other.items, items));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,hasChild,parent,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'TerritoryListItemModel(id: $id, name: $name, hasChild: $hasChild, parent: $parent, items: $items)';
}


}

/// @nodoc
abstract mixin class $TerritoryListItemModelCopyWith<$Res>  {
  factory $TerritoryListItemModelCopyWith(TerritoryListItemModel value, $Res Function(TerritoryListItemModel) _then) = _$TerritoryListItemModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, bool hasChild, TerritoryListItemModel? parent, List<TerritoryListItemModel> items
});


$TerritoryListItemModelCopyWith<$Res>? get parent;

}
/// @nodoc
class _$TerritoryListItemModelCopyWithImpl<$Res>
    implements $TerritoryListItemModelCopyWith<$Res> {
  _$TerritoryListItemModelCopyWithImpl(this._self, this._then);

  final TerritoryListItemModel _self;
  final $Res Function(TerritoryListItemModel) _then;

/// Create a copy of TerritoryListItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? hasChild = null,Object? parent = freezed,Object? items = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,hasChild: null == hasChild ? _self.hasChild : hasChild // ignore: cast_nullable_to_non_nullable
as bool,parent: freezed == parent ? _self.parent : parent // ignore: cast_nullable_to_non_nullable
as TerritoryListItemModel?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<TerritoryListItemModel>,
  ));
}
/// Create a copy of TerritoryListItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TerritoryListItemModelCopyWith<$Res>? get parent {
    if (_self.parent == null) {
    return null;
  }

  return $TerritoryListItemModelCopyWith<$Res>(_self.parent!, (value) {
    return _then(_self.copyWith(parent: value));
  });
}
}


/// Adds pattern-matching-related methods to [TerritoryListItemModel].
extension TerritoryListItemModelPatterns on TerritoryListItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TerritoryListItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TerritoryListItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TerritoryListItemModel value)  $default,){
final _that = this;
switch (_that) {
case _TerritoryListItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TerritoryListItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _TerritoryListItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  bool hasChild,  TerritoryListItemModel? parent,  List<TerritoryListItemModel> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TerritoryListItemModel() when $default != null:
return $default(_that.id,_that.name,_that.hasChild,_that.parent,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  bool hasChild,  TerritoryListItemModel? parent,  List<TerritoryListItemModel> items)  $default,) {final _that = this;
switch (_that) {
case _TerritoryListItemModel():
return $default(_that.id,_that.name,_that.hasChild,_that.parent,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  bool hasChild,  TerritoryListItemModel? parent,  List<TerritoryListItemModel> items)?  $default,) {final _that = this;
switch (_that) {
case _TerritoryListItemModel() when $default != null:
return $default(_that.id,_that.name,_that.hasChild,_that.parent,_that.items);case _:
  return null;

}
}

}

/// @nodoc


class _TerritoryListItemModel implements TerritoryListItemModel {
  const _TerritoryListItemModel({required this.id, required this.name, required this.hasChild, this.parent, final  List<TerritoryListItemModel> items = const []}): _items = items;
  

@override final  String id;
@override final  String name;
@override final  bool hasChild;
@override final  TerritoryListItemModel? parent;
 final  List<TerritoryListItemModel> _items;
@override@JsonKey() List<TerritoryListItemModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of TerritoryListItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TerritoryListItemModelCopyWith<_TerritoryListItemModel> get copyWith => __$TerritoryListItemModelCopyWithImpl<_TerritoryListItemModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TerritoryListItemModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.hasChild, hasChild) || other.hasChild == hasChild)&&(identical(other.parent, parent) || other.parent == parent)&&const DeepCollectionEquality().equals(other._items, _items));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,hasChild,parent,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'TerritoryListItemModel(id: $id, name: $name, hasChild: $hasChild, parent: $parent, items: $items)';
}


}

/// @nodoc
abstract mixin class _$TerritoryListItemModelCopyWith<$Res> implements $TerritoryListItemModelCopyWith<$Res> {
  factory _$TerritoryListItemModelCopyWith(_TerritoryListItemModel value, $Res Function(_TerritoryListItemModel) _then) = __$TerritoryListItemModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, bool hasChild, TerritoryListItemModel? parent, List<TerritoryListItemModel> items
});


@override $TerritoryListItemModelCopyWith<$Res>? get parent;

}
/// @nodoc
class __$TerritoryListItemModelCopyWithImpl<$Res>
    implements _$TerritoryListItemModelCopyWith<$Res> {
  __$TerritoryListItemModelCopyWithImpl(this._self, this._then);

  final _TerritoryListItemModel _self;
  final $Res Function(_TerritoryListItemModel) _then;

/// Create a copy of TerritoryListItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? hasChild = null,Object? parent = freezed,Object? items = null,}) {
  return _then(_TerritoryListItemModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,hasChild: null == hasChild ? _self.hasChild : hasChild // ignore: cast_nullable_to_non_nullable
as bool,parent: freezed == parent ? _self.parent : parent // ignore: cast_nullable_to_non_nullable
as TerritoryListItemModel?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<TerritoryListItemModel>,
  ));
}

/// Create a copy of TerritoryListItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TerritoryListItemModelCopyWith<$Res>? get parent {
    if (_self.parent == null) {
    return null;
  }

  return $TerritoryListItemModelCopyWith<$Res>(_self.parent!, (value) {
    return _then(_self.copyWith(parent: value));
  });
}
}

// dart format on
