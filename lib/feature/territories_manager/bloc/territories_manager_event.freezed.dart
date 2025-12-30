// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'territories_manager_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TerritoriesManagerEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TerritoriesManagerEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TerritoriesManagerEvent()';
}


}

/// @nodoc
class $TerritoriesManagerEventCopyWith<$Res>  {
$TerritoriesManagerEventCopyWith(TerritoriesManagerEvent _, $Res Function(TerritoriesManagerEvent) __);
}


/// Adds pattern-matching-related methods to [TerritoriesManagerEvent].
extension TerritoriesManagerEventPatterns on TerritoriesManagerEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadTerritoryModelsEvent value)?  loadTerritoryModels,TResult Function( SelectTerritoryModelEvent value)?  selectTerritoryModel,TResult Function( LoadTerritoriesEvent value)?  loadTerritories,TResult Function( UpdateTerritoryModelsSearchActiveEvent value)?  updateTerritoryModelsSearchActive,TResult Function( UpdateTerritoriesSearchActiveEvent value)?  updateTerritoriesSearchActive,TResult Function( UpdateSortOrderEvent value)?  updateSortOrder,TResult Function( UpdateSortFieldEvent value)?  updateSortField,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadTerritoryModelsEvent() when loadTerritoryModels != null:
return loadTerritoryModels(_that);case SelectTerritoryModelEvent() when selectTerritoryModel != null:
return selectTerritoryModel(_that);case LoadTerritoriesEvent() when loadTerritories != null:
return loadTerritories(_that);case UpdateTerritoryModelsSearchActiveEvent() when updateTerritoryModelsSearchActive != null:
return updateTerritoryModelsSearchActive(_that);case UpdateTerritoriesSearchActiveEvent() when updateTerritoriesSearchActive != null:
return updateTerritoriesSearchActive(_that);case UpdateSortOrderEvent() when updateSortOrder != null:
return updateSortOrder(_that);case UpdateSortFieldEvent() when updateSortField != null:
return updateSortField(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadTerritoryModelsEvent value)  loadTerritoryModels,required TResult Function( SelectTerritoryModelEvent value)  selectTerritoryModel,required TResult Function( LoadTerritoriesEvent value)  loadTerritories,required TResult Function( UpdateTerritoryModelsSearchActiveEvent value)  updateTerritoryModelsSearchActive,required TResult Function( UpdateTerritoriesSearchActiveEvent value)  updateTerritoriesSearchActive,required TResult Function( UpdateSortOrderEvent value)  updateSortOrder,required TResult Function( UpdateSortFieldEvent value)  updateSortField,}){
final _that = this;
switch (_that) {
case LoadTerritoryModelsEvent():
return loadTerritoryModels(_that);case SelectTerritoryModelEvent():
return selectTerritoryModel(_that);case LoadTerritoriesEvent():
return loadTerritories(_that);case UpdateTerritoryModelsSearchActiveEvent():
return updateTerritoryModelsSearchActive(_that);case UpdateTerritoriesSearchActiveEvent():
return updateTerritoriesSearchActive(_that);case UpdateSortOrderEvent():
return updateSortOrder(_that);case UpdateSortFieldEvent():
return updateSortField(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadTerritoryModelsEvent value)?  loadTerritoryModels,TResult? Function( SelectTerritoryModelEvent value)?  selectTerritoryModel,TResult? Function( LoadTerritoriesEvent value)?  loadTerritories,TResult? Function( UpdateTerritoryModelsSearchActiveEvent value)?  updateTerritoryModelsSearchActive,TResult? Function( UpdateTerritoriesSearchActiveEvent value)?  updateTerritoriesSearchActive,TResult? Function( UpdateSortOrderEvent value)?  updateSortOrder,TResult? Function( UpdateSortFieldEvent value)?  updateSortField,}){
final _that = this;
switch (_that) {
case LoadTerritoryModelsEvent() when loadTerritoryModels != null:
return loadTerritoryModels(_that);case SelectTerritoryModelEvent() when selectTerritoryModel != null:
return selectTerritoryModel(_that);case LoadTerritoriesEvent() when loadTerritories != null:
return loadTerritories(_that);case UpdateTerritoryModelsSearchActiveEvent() when updateTerritoryModelsSearchActive != null:
return updateTerritoryModelsSearchActive(_that);case UpdateTerritoriesSearchActiveEvent() when updateTerritoriesSearchActive != null:
return updateTerritoriesSearchActive(_that);case UpdateSortOrderEvent() when updateSortOrder != null:
return updateSortOrder(_that);case UpdateSortFieldEvent() when updateSortField != null:
return updateSortField(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool reset,  String? searchText)?  loadTerritoryModels,TResult Function( TerritoryModel model)?  selectTerritoryModel,TResult Function( bool reset,  TerritoryModel model,  TerritoryListItemModel? parent,  String? searchText)?  loadTerritories,TResult Function( bool value)?  updateTerritoryModelsSearchActive,TResult Function( bool value)?  updateTerritoriesSearchActive,TResult Function( SortOrder value)?  updateSortOrder,TResult Function( SortField value)?  updateSortField,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadTerritoryModelsEvent() when loadTerritoryModels != null:
return loadTerritoryModels(_that.reset,_that.searchText);case SelectTerritoryModelEvent() when selectTerritoryModel != null:
return selectTerritoryModel(_that.model);case LoadTerritoriesEvent() when loadTerritories != null:
return loadTerritories(_that.reset,_that.model,_that.parent,_that.searchText);case UpdateTerritoryModelsSearchActiveEvent() when updateTerritoryModelsSearchActive != null:
return updateTerritoryModelsSearchActive(_that.value);case UpdateTerritoriesSearchActiveEvent() when updateTerritoriesSearchActive != null:
return updateTerritoriesSearchActive(_that.value);case UpdateSortOrderEvent() when updateSortOrder != null:
return updateSortOrder(_that.value);case UpdateSortFieldEvent() when updateSortField != null:
return updateSortField(_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool reset,  String? searchText)  loadTerritoryModels,required TResult Function( TerritoryModel model)  selectTerritoryModel,required TResult Function( bool reset,  TerritoryModel model,  TerritoryListItemModel? parent,  String? searchText)  loadTerritories,required TResult Function( bool value)  updateTerritoryModelsSearchActive,required TResult Function( bool value)  updateTerritoriesSearchActive,required TResult Function( SortOrder value)  updateSortOrder,required TResult Function( SortField value)  updateSortField,}) {final _that = this;
switch (_that) {
case LoadTerritoryModelsEvent():
return loadTerritoryModels(_that.reset,_that.searchText);case SelectTerritoryModelEvent():
return selectTerritoryModel(_that.model);case LoadTerritoriesEvent():
return loadTerritories(_that.reset,_that.model,_that.parent,_that.searchText);case UpdateTerritoryModelsSearchActiveEvent():
return updateTerritoryModelsSearchActive(_that.value);case UpdateTerritoriesSearchActiveEvent():
return updateTerritoriesSearchActive(_that.value);case UpdateSortOrderEvent():
return updateSortOrder(_that.value);case UpdateSortFieldEvent():
return updateSortField(_that.value);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool reset,  String? searchText)?  loadTerritoryModels,TResult? Function( TerritoryModel model)?  selectTerritoryModel,TResult? Function( bool reset,  TerritoryModel model,  TerritoryListItemModel? parent,  String? searchText)?  loadTerritories,TResult? Function( bool value)?  updateTerritoryModelsSearchActive,TResult? Function( bool value)?  updateTerritoriesSearchActive,TResult? Function( SortOrder value)?  updateSortOrder,TResult? Function( SortField value)?  updateSortField,}) {final _that = this;
switch (_that) {
case LoadTerritoryModelsEvent() when loadTerritoryModels != null:
return loadTerritoryModels(_that.reset,_that.searchText);case SelectTerritoryModelEvent() when selectTerritoryModel != null:
return selectTerritoryModel(_that.model);case LoadTerritoriesEvent() when loadTerritories != null:
return loadTerritories(_that.reset,_that.model,_that.parent,_that.searchText);case UpdateTerritoryModelsSearchActiveEvent() when updateTerritoryModelsSearchActive != null:
return updateTerritoryModelsSearchActive(_that.value);case UpdateTerritoriesSearchActiveEvent() when updateTerritoriesSearchActive != null:
return updateTerritoriesSearchActive(_that.value);case UpdateSortOrderEvent() when updateSortOrder != null:
return updateSortOrder(_that.value);case UpdateSortFieldEvent() when updateSortField != null:
return updateSortField(_that.value);case _:
  return null;

}
}

}

/// @nodoc


class LoadTerritoryModelsEvent implements TerritoriesManagerEvent {
  const LoadTerritoryModelsEvent({required this.reset, this.searchText});
  

 final  bool reset;
 final  String? searchText;

/// Create a copy of TerritoriesManagerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadTerritoryModelsEventCopyWith<LoadTerritoryModelsEvent> get copyWith => _$LoadTerritoryModelsEventCopyWithImpl<LoadTerritoryModelsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadTerritoryModelsEvent&&(identical(other.reset, reset) || other.reset == reset)&&(identical(other.searchText, searchText) || other.searchText == searchText));
}


@override
int get hashCode => Object.hash(runtimeType,reset,searchText);

@override
String toString() {
  return 'TerritoriesManagerEvent.loadTerritoryModels(reset: $reset, searchText: $searchText)';
}


}

/// @nodoc
abstract mixin class $LoadTerritoryModelsEventCopyWith<$Res> implements $TerritoriesManagerEventCopyWith<$Res> {
  factory $LoadTerritoryModelsEventCopyWith(LoadTerritoryModelsEvent value, $Res Function(LoadTerritoryModelsEvent) _then) = _$LoadTerritoryModelsEventCopyWithImpl;
@useResult
$Res call({
 bool reset, String? searchText
});




}
/// @nodoc
class _$LoadTerritoryModelsEventCopyWithImpl<$Res>
    implements $LoadTerritoryModelsEventCopyWith<$Res> {
  _$LoadTerritoryModelsEventCopyWithImpl(this._self, this._then);

  final LoadTerritoryModelsEvent _self;
  final $Res Function(LoadTerritoryModelsEvent) _then;

/// Create a copy of TerritoriesManagerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reset = null,Object? searchText = freezed,}) {
  return _then(LoadTerritoryModelsEvent(
reset: null == reset ? _self.reset : reset // ignore: cast_nullable_to_non_nullable
as bool,searchText: freezed == searchText ? _self.searchText : searchText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class SelectTerritoryModelEvent implements TerritoriesManagerEvent {
  const SelectTerritoryModelEvent({required this.model});
  

 final  TerritoryModel model;

/// Create a copy of TerritoriesManagerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectTerritoryModelEventCopyWith<SelectTerritoryModelEvent> get copyWith => _$SelectTerritoryModelEventCopyWithImpl<SelectTerritoryModelEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectTerritoryModelEvent&&(identical(other.model, model) || other.model == model));
}


@override
int get hashCode => Object.hash(runtimeType,model);

@override
String toString() {
  return 'TerritoriesManagerEvent.selectTerritoryModel(model: $model)';
}


}

/// @nodoc
abstract mixin class $SelectTerritoryModelEventCopyWith<$Res> implements $TerritoriesManagerEventCopyWith<$Res> {
  factory $SelectTerritoryModelEventCopyWith(SelectTerritoryModelEvent value, $Res Function(SelectTerritoryModelEvent) _then) = _$SelectTerritoryModelEventCopyWithImpl;
@useResult
$Res call({
 TerritoryModel model
});


$TerritoryModelCopyWith<$Res> get model;

}
/// @nodoc
class _$SelectTerritoryModelEventCopyWithImpl<$Res>
    implements $SelectTerritoryModelEventCopyWith<$Res> {
  _$SelectTerritoryModelEventCopyWithImpl(this._self, this._then);

  final SelectTerritoryModelEvent _self;
  final $Res Function(SelectTerritoryModelEvent) _then;

/// Create a copy of TerritoriesManagerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? model = null,}) {
  return _then(SelectTerritoryModelEvent(
model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as TerritoryModel,
  ));
}

/// Create a copy of TerritoriesManagerEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TerritoryModelCopyWith<$Res> get model {
  
  return $TerritoryModelCopyWith<$Res>(_self.model, (value) {
    return _then(_self.copyWith(model: value));
  });
}
}

/// @nodoc


class LoadTerritoriesEvent implements TerritoriesManagerEvent {
  const LoadTerritoriesEvent({required this.reset, required this.model, required this.parent, this.searchText});
  

 final  bool reset;
 final  TerritoryModel model;
 final  TerritoryListItemModel? parent;
 final  String? searchText;

/// Create a copy of TerritoriesManagerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadTerritoriesEventCopyWith<LoadTerritoriesEvent> get copyWith => _$LoadTerritoriesEventCopyWithImpl<LoadTerritoriesEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadTerritoriesEvent&&(identical(other.reset, reset) || other.reset == reset)&&(identical(other.model, model) || other.model == model)&&(identical(other.parent, parent) || other.parent == parent)&&(identical(other.searchText, searchText) || other.searchText == searchText));
}


@override
int get hashCode => Object.hash(runtimeType,reset,model,parent,searchText);

@override
String toString() {
  return 'TerritoriesManagerEvent.loadTerritories(reset: $reset, model: $model, parent: $parent, searchText: $searchText)';
}


}

/// @nodoc
abstract mixin class $LoadTerritoriesEventCopyWith<$Res> implements $TerritoriesManagerEventCopyWith<$Res> {
  factory $LoadTerritoriesEventCopyWith(LoadTerritoriesEvent value, $Res Function(LoadTerritoriesEvent) _then) = _$LoadTerritoriesEventCopyWithImpl;
@useResult
$Res call({
 bool reset, TerritoryModel model, TerritoryListItemModel? parent, String? searchText
});


$TerritoryModelCopyWith<$Res> get model;$TerritoryListItemModelCopyWith<$Res>? get parent;

}
/// @nodoc
class _$LoadTerritoriesEventCopyWithImpl<$Res>
    implements $LoadTerritoriesEventCopyWith<$Res> {
  _$LoadTerritoriesEventCopyWithImpl(this._self, this._then);

  final LoadTerritoriesEvent _self;
  final $Res Function(LoadTerritoriesEvent) _then;

/// Create a copy of TerritoriesManagerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reset = null,Object? model = null,Object? parent = freezed,Object? searchText = freezed,}) {
  return _then(LoadTerritoriesEvent(
reset: null == reset ? _self.reset : reset // ignore: cast_nullable_to_non_nullable
as bool,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as TerritoryModel,parent: freezed == parent ? _self.parent : parent // ignore: cast_nullable_to_non_nullable
as TerritoryListItemModel?,searchText: freezed == searchText ? _self.searchText : searchText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of TerritoriesManagerEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TerritoryModelCopyWith<$Res> get model {
  
  return $TerritoryModelCopyWith<$Res>(_self.model, (value) {
    return _then(_self.copyWith(model: value));
  });
}/// Create a copy of TerritoriesManagerEvent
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

/// @nodoc


class UpdateTerritoryModelsSearchActiveEvent implements TerritoriesManagerEvent {
  const UpdateTerritoryModelsSearchActiveEvent({required this.value});
  

 final  bool value;

/// Create a copy of TerritoriesManagerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateTerritoryModelsSearchActiveEventCopyWith<UpdateTerritoryModelsSearchActiveEvent> get copyWith => _$UpdateTerritoryModelsSearchActiveEventCopyWithImpl<UpdateTerritoryModelsSearchActiveEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateTerritoryModelsSearchActiveEvent&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'TerritoriesManagerEvent.updateTerritoryModelsSearchActive(value: $value)';
}


}

/// @nodoc
abstract mixin class $UpdateTerritoryModelsSearchActiveEventCopyWith<$Res> implements $TerritoriesManagerEventCopyWith<$Res> {
  factory $UpdateTerritoryModelsSearchActiveEventCopyWith(UpdateTerritoryModelsSearchActiveEvent value, $Res Function(UpdateTerritoryModelsSearchActiveEvent) _then) = _$UpdateTerritoryModelsSearchActiveEventCopyWithImpl;
@useResult
$Res call({
 bool value
});




}
/// @nodoc
class _$UpdateTerritoryModelsSearchActiveEventCopyWithImpl<$Res>
    implements $UpdateTerritoryModelsSearchActiveEventCopyWith<$Res> {
  _$UpdateTerritoryModelsSearchActiveEventCopyWithImpl(this._self, this._then);

  final UpdateTerritoryModelsSearchActiveEvent _self;
  final $Res Function(UpdateTerritoryModelsSearchActiveEvent) _then;

/// Create a copy of TerritoriesManagerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(UpdateTerritoryModelsSearchActiveEvent(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class UpdateTerritoriesSearchActiveEvent implements TerritoriesManagerEvent {
  const UpdateTerritoriesSearchActiveEvent({required this.value});
  

 final  bool value;

/// Create a copy of TerritoriesManagerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateTerritoriesSearchActiveEventCopyWith<UpdateTerritoriesSearchActiveEvent> get copyWith => _$UpdateTerritoriesSearchActiveEventCopyWithImpl<UpdateTerritoriesSearchActiveEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateTerritoriesSearchActiveEvent&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'TerritoriesManagerEvent.updateTerritoriesSearchActive(value: $value)';
}


}

/// @nodoc
abstract mixin class $UpdateTerritoriesSearchActiveEventCopyWith<$Res> implements $TerritoriesManagerEventCopyWith<$Res> {
  factory $UpdateTerritoriesSearchActiveEventCopyWith(UpdateTerritoriesSearchActiveEvent value, $Res Function(UpdateTerritoriesSearchActiveEvent) _then) = _$UpdateTerritoriesSearchActiveEventCopyWithImpl;
@useResult
$Res call({
 bool value
});




}
/// @nodoc
class _$UpdateTerritoriesSearchActiveEventCopyWithImpl<$Res>
    implements $UpdateTerritoriesSearchActiveEventCopyWith<$Res> {
  _$UpdateTerritoriesSearchActiveEventCopyWithImpl(this._self, this._then);

  final UpdateTerritoriesSearchActiveEvent _self;
  final $Res Function(UpdateTerritoriesSearchActiveEvent) _then;

/// Create a copy of TerritoriesManagerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(UpdateTerritoriesSearchActiveEvent(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class UpdateSortOrderEvent implements TerritoriesManagerEvent {
  const UpdateSortOrderEvent({required this.value});
  

 final  SortOrder value;

/// Create a copy of TerritoriesManagerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateSortOrderEventCopyWith<UpdateSortOrderEvent> get copyWith => _$UpdateSortOrderEventCopyWithImpl<UpdateSortOrderEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateSortOrderEvent&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'TerritoriesManagerEvent.updateSortOrder(value: $value)';
}


}

/// @nodoc
abstract mixin class $UpdateSortOrderEventCopyWith<$Res> implements $TerritoriesManagerEventCopyWith<$Res> {
  factory $UpdateSortOrderEventCopyWith(UpdateSortOrderEvent value, $Res Function(UpdateSortOrderEvent) _then) = _$UpdateSortOrderEventCopyWithImpl;
@useResult
$Res call({
 SortOrder value
});




}
/// @nodoc
class _$UpdateSortOrderEventCopyWithImpl<$Res>
    implements $UpdateSortOrderEventCopyWith<$Res> {
  _$UpdateSortOrderEventCopyWithImpl(this._self, this._then);

  final UpdateSortOrderEvent _self;
  final $Res Function(UpdateSortOrderEvent) _then;

/// Create a copy of TerritoriesManagerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(UpdateSortOrderEvent(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as SortOrder,
  ));
}


}

/// @nodoc


class UpdateSortFieldEvent implements TerritoriesManagerEvent {
  const UpdateSortFieldEvent({required this.value});
  

 final  SortField value;

/// Create a copy of TerritoriesManagerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateSortFieldEventCopyWith<UpdateSortFieldEvent> get copyWith => _$UpdateSortFieldEventCopyWithImpl<UpdateSortFieldEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateSortFieldEvent&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'TerritoriesManagerEvent.updateSortField(value: $value)';
}


}

/// @nodoc
abstract mixin class $UpdateSortFieldEventCopyWith<$Res> implements $TerritoriesManagerEventCopyWith<$Res> {
  factory $UpdateSortFieldEventCopyWith(UpdateSortFieldEvent value, $Res Function(UpdateSortFieldEvent) _then) = _$UpdateSortFieldEventCopyWithImpl;
@useResult
$Res call({
 SortField value
});




}
/// @nodoc
class _$UpdateSortFieldEventCopyWithImpl<$Res>
    implements $UpdateSortFieldEventCopyWith<$Res> {
  _$UpdateSortFieldEventCopyWithImpl(this._self, this._then);

  final UpdateSortFieldEvent _self;
  final $Res Function(UpdateSortFieldEvent) _then;

/// Create a copy of TerritoriesManagerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(UpdateSortFieldEvent(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as SortField,
  ));
}


}

// dart format on
