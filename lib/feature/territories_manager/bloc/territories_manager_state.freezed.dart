// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'territories_manager_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TerritoriesManagerState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TerritoriesManagerState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TerritoriesManagerState()';
}


}

/// @nodoc
class $TerritoriesManagerStateCopyWith<$Res>  {
$TerritoriesManagerStateCopyWith(TerritoriesManagerState _, $Res Function(TerritoriesManagerState) __);
}


/// Adds pattern-matching-related methods to [TerritoriesManagerState].
extension TerritoriesManagerStatePatterns on TerritoriesManagerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadingTerritoriesManagerState value)?  loading,TResult Function( LoadedTerritoriesManagerState value)?  loaded,TResult Function( ErrorTerritoriesManagerState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadingTerritoriesManagerState() when loading != null:
return loading(_that);case LoadedTerritoriesManagerState() when loaded != null:
return loaded(_that);case ErrorTerritoriesManagerState() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadingTerritoriesManagerState value)  loading,required TResult Function( LoadedTerritoriesManagerState value)  loaded,required TResult Function( ErrorTerritoriesManagerState value)  error,}){
final _that = this;
switch (_that) {
case LoadingTerritoriesManagerState():
return loading(_that);case LoadedTerritoriesManagerState():
return loaded(_that);case ErrorTerritoriesManagerState():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadingTerritoriesManagerState value)?  loading,TResult? Function( LoadedTerritoriesManagerState value)?  loaded,TResult? Function( ErrorTerritoriesManagerState value)?  error,}){
final _that = this;
switch (_that) {
case LoadingTerritoriesManagerState() when loading != null:
return loading(_that);case LoadedTerritoriesManagerState() when loaded != null:
return loaded(_that);case ErrorTerritoriesManagerState() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<TerritoryModel> territoryModels,  TerritoryModel? selectedTerritory,  Map<TerritoryListItemModel, (LoadingState, List<TerritoryListItemModel>)> territories,  bool isTerritoryModelsLastPage,  bool isLoadingTerritoryModels,  bool isLoadingTerritories,  bool isTerritoryModelsSearchActive,  bool isTerritoriesSearchActive,  SortOrder sortOrder,  SortField sortField,  String? territoryModelsSearchText,  String? territoriesItemsSearchText)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadingTerritoriesManagerState() when loading != null:
return loading();case LoadedTerritoriesManagerState() when loaded != null:
return loaded(_that.territoryModels,_that.selectedTerritory,_that.territories,_that.isTerritoryModelsLastPage,_that.isLoadingTerritoryModels,_that.isLoadingTerritories,_that.isTerritoryModelsSearchActive,_that.isTerritoriesSearchActive,_that.sortOrder,_that.sortField,_that.territoryModelsSearchText,_that.territoriesItemsSearchText);case ErrorTerritoriesManagerState() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<TerritoryModel> territoryModels,  TerritoryModel? selectedTerritory,  Map<TerritoryListItemModel, (LoadingState, List<TerritoryListItemModel>)> territories,  bool isTerritoryModelsLastPage,  bool isLoadingTerritoryModels,  bool isLoadingTerritories,  bool isTerritoryModelsSearchActive,  bool isTerritoriesSearchActive,  SortOrder sortOrder,  SortField sortField,  String? territoryModelsSearchText,  String? territoriesItemsSearchText)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case LoadingTerritoriesManagerState():
return loading();case LoadedTerritoriesManagerState():
return loaded(_that.territoryModels,_that.selectedTerritory,_that.territories,_that.isTerritoryModelsLastPage,_that.isLoadingTerritoryModels,_that.isLoadingTerritories,_that.isTerritoryModelsSearchActive,_that.isTerritoriesSearchActive,_that.sortOrder,_that.sortField,_that.territoryModelsSearchText,_that.territoriesItemsSearchText);case ErrorTerritoriesManagerState():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<TerritoryModel> territoryModels,  TerritoryModel? selectedTerritory,  Map<TerritoryListItemModel, (LoadingState, List<TerritoryListItemModel>)> territories,  bool isTerritoryModelsLastPage,  bool isLoadingTerritoryModels,  bool isLoadingTerritories,  bool isTerritoryModelsSearchActive,  bool isTerritoriesSearchActive,  SortOrder sortOrder,  SortField sortField,  String? territoryModelsSearchText,  String? territoriesItemsSearchText)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case LoadingTerritoriesManagerState() when loading != null:
return loading();case LoadedTerritoriesManagerState() when loaded != null:
return loaded(_that.territoryModels,_that.selectedTerritory,_that.territories,_that.isTerritoryModelsLastPage,_that.isLoadingTerritoryModels,_that.isLoadingTerritories,_that.isTerritoryModelsSearchActive,_that.isTerritoriesSearchActive,_that.sortOrder,_that.sortField,_that.territoryModelsSearchText,_that.territoriesItemsSearchText);case ErrorTerritoriesManagerState() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class LoadingTerritoriesManagerState implements TerritoriesManagerState {
  const LoadingTerritoriesManagerState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingTerritoriesManagerState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TerritoriesManagerState.loading()';
}


}




/// @nodoc


class LoadedTerritoriesManagerState implements TerritoriesManagerState {
  const LoadedTerritoriesManagerState({required final  List<TerritoryModel> territoryModels, required this.selectedTerritory, required final  Map<TerritoryListItemModel, (LoadingState, List<TerritoryListItemModel>)> territories, required this.isTerritoryModelsLastPage, required this.isLoadingTerritoryModels, required this.isLoadingTerritories, required this.isTerritoryModelsSearchActive, required this.isTerritoriesSearchActive, required this.sortOrder, required this.sortField, this.territoryModelsSearchText, this.territoriesItemsSearchText}): _territoryModels = territoryModels,_territories = territories;
  

 final  List<TerritoryModel> _territoryModels;
 List<TerritoryModel> get territoryModels {
  if (_territoryModels is EqualUnmodifiableListView) return _territoryModels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_territoryModels);
}

 final  TerritoryModel? selectedTerritory;
 final  Map<TerritoryListItemModel, (LoadingState, List<TerritoryListItemModel>)> _territories;
 Map<TerritoryListItemModel, (LoadingState, List<TerritoryListItemModel>)> get territories {
  if (_territories is EqualUnmodifiableMapView) return _territories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_territories);
}

 final  bool isTerritoryModelsLastPage;
 final  bool isLoadingTerritoryModels;
 final  bool isLoadingTerritories;
 final  bool isTerritoryModelsSearchActive;
 final  bool isTerritoriesSearchActive;
 final  SortOrder sortOrder;
 final  SortField sortField;
 final  String? territoryModelsSearchText;
 final  String? territoriesItemsSearchText;

/// Create a copy of TerritoriesManagerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedTerritoriesManagerStateCopyWith<LoadedTerritoriesManagerState> get copyWith => _$LoadedTerritoriesManagerStateCopyWithImpl<LoadedTerritoriesManagerState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedTerritoriesManagerState&&const DeepCollectionEquality().equals(other._territoryModels, _territoryModels)&&(identical(other.selectedTerritory, selectedTerritory) || other.selectedTerritory == selectedTerritory)&&const DeepCollectionEquality().equals(other._territories, _territories)&&(identical(other.isTerritoryModelsLastPage, isTerritoryModelsLastPage) || other.isTerritoryModelsLastPage == isTerritoryModelsLastPage)&&(identical(other.isLoadingTerritoryModels, isLoadingTerritoryModels) || other.isLoadingTerritoryModels == isLoadingTerritoryModels)&&(identical(other.isLoadingTerritories, isLoadingTerritories) || other.isLoadingTerritories == isLoadingTerritories)&&(identical(other.isTerritoryModelsSearchActive, isTerritoryModelsSearchActive) || other.isTerritoryModelsSearchActive == isTerritoryModelsSearchActive)&&(identical(other.isTerritoriesSearchActive, isTerritoriesSearchActive) || other.isTerritoriesSearchActive == isTerritoriesSearchActive)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.sortField, sortField) || other.sortField == sortField)&&(identical(other.territoryModelsSearchText, territoryModelsSearchText) || other.territoryModelsSearchText == territoryModelsSearchText)&&(identical(other.territoriesItemsSearchText, territoriesItemsSearchText) || other.territoriesItemsSearchText == territoriesItemsSearchText));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_territoryModels),selectedTerritory,const DeepCollectionEquality().hash(_territories),isTerritoryModelsLastPage,isLoadingTerritoryModels,isLoadingTerritories,isTerritoryModelsSearchActive,isTerritoriesSearchActive,sortOrder,sortField,territoryModelsSearchText,territoriesItemsSearchText);

@override
String toString() {
  return 'TerritoriesManagerState.loaded(territoryModels: $territoryModels, selectedTerritory: $selectedTerritory, territories: $territories, isTerritoryModelsLastPage: $isTerritoryModelsLastPage, isLoadingTerritoryModels: $isLoadingTerritoryModels, isLoadingTerritories: $isLoadingTerritories, isTerritoryModelsSearchActive: $isTerritoryModelsSearchActive, isTerritoriesSearchActive: $isTerritoriesSearchActive, sortOrder: $sortOrder, sortField: $sortField, territoryModelsSearchText: $territoryModelsSearchText, territoriesItemsSearchText: $territoriesItemsSearchText)';
}


}

/// @nodoc
abstract mixin class $LoadedTerritoriesManagerStateCopyWith<$Res> implements $TerritoriesManagerStateCopyWith<$Res> {
  factory $LoadedTerritoriesManagerStateCopyWith(LoadedTerritoriesManagerState value, $Res Function(LoadedTerritoriesManagerState) _then) = _$LoadedTerritoriesManagerStateCopyWithImpl;
@useResult
$Res call({
 List<TerritoryModel> territoryModels, TerritoryModel? selectedTerritory, Map<TerritoryListItemModel, (LoadingState, List<TerritoryListItemModel>)> territories, bool isTerritoryModelsLastPage, bool isLoadingTerritoryModels, bool isLoadingTerritories, bool isTerritoryModelsSearchActive, bool isTerritoriesSearchActive, SortOrder sortOrder, SortField sortField, String? territoryModelsSearchText, String? territoriesItemsSearchText
});


$TerritoryModelCopyWith<$Res>? get selectedTerritory;

}
/// @nodoc
class _$LoadedTerritoriesManagerStateCopyWithImpl<$Res>
    implements $LoadedTerritoriesManagerStateCopyWith<$Res> {
  _$LoadedTerritoriesManagerStateCopyWithImpl(this._self, this._then);

  final LoadedTerritoriesManagerState _self;
  final $Res Function(LoadedTerritoriesManagerState) _then;

/// Create a copy of TerritoriesManagerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? territoryModels = null,Object? selectedTerritory = freezed,Object? territories = null,Object? isTerritoryModelsLastPage = null,Object? isLoadingTerritoryModels = null,Object? isLoadingTerritories = null,Object? isTerritoryModelsSearchActive = null,Object? isTerritoriesSearchActive = null,Object? sortOrder = null,Object? sortField = null,Object? territoryModelsSearchText = freezed,Object? territoriesItemsSearchText = freezed,}) {
  return _then(LoadedTerritoriesManagerState(
territoryModels: null == territoryModels ? _self._territoryModels : territoryModels // ignore: cast_nullable_to_non_nullable
as List<TerritoryModel>,selectedTerritory: freezed == selectedTerritory ? _self.selectedTerritory : selectedTerritory // ignore: cast_nullable_to_non_nullable
as TerritoryModel?,territories: null == territories ? _self._territories : territories // ignore: cast_nullable_to_non_nullable
as Map<TerritoryListItemModel, (LoadingState, List<TerritoryListItemModel>)>,isTerritoryModelsLastPage: null == isTerritoryModelsLastPage ? _self.isTerritoryModelsLastPage : isTerritoryModelsLastPage // ignore: cast_nullable_to_non_nullable
as bool,isLoadingTerritoryModels: null == isLoadingTerritoryModels ? _self.isLoadingTerritoryModels : isLoadingTerritoryModels // ignore: cast_nullable_to_non_nullable
as bool,isLoadingTerritories: null == isLoadingTerritories ? _self.isLoadingTerritories : isLoadingTerritories // ignore: cast_nullable_to_non_nullable
as bool,isTerritoryModelsSearchActive: null == isTerritoryModelsSearchActive ? _self.isTerritoryModelsSearchActive : isTerritoryModelsSearchActive // ignore: cast_nullable_to_non_nullable
as bool,isTerritoriesSearchActive: null == isTerritoriesSearchActive ? _self.isTerritoriesSearchActive : isTerritoriesSearchActive // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as SortOrder,sortField: null == sortField ? _self.sortField : sortField // ignore: cast_nullable_to_non_nullable
as SortField,territoryModelsSearchText: freezed == territoryModelsSearchText ? _self.territoryModelsSearchText : territoryModelsSearchText // ignore: cast_nullable_to_non_nullable
as String?,territoriesItemsSearchText: freezed == territoriesItemsSearchText ? _self.territoriesItemsSearchText : territoriesItemsSearchText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of TerritoriesManagerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TerritoryModelCopyWith<$Res>? get selectedTerritory {
    if (_self.selectedTerritory == null) {
    return null;
  }

  return $TerritoryModelCopyWith<$Res>(_self.selectedTerritory!, (value) {
    return _then(_self.copyWith(selectedTerritory: value));
  });
}
}

/// @nodoc


class ErrorTerritoriesManagerState implements TerritoriesManagerState {
  const ErrorTerritoriesManagerState(this.message);
  

 final  String message;

/// Create a copy of TerritoriesManagerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorTerritoriesManagerStateCopyWith<ErrorTerritoriesManagerState> get copyWith => _$ErrorTerritoriesManagerStateCopyWithImpl<ErrorTerritoriesManagerState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorTerritoriesManagerState&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'TerritoriesManagerState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorTerritoriesManagerStateCopyWith<$Res> implements $TerritoriesManagerStateCopyWith<$Res> {
  factory $ErrorTerritoriesManagerStateCopyWith(ErrorTerritoriesManagerState value, $Res Function(ErrorTerritoriesManagerState) _then) = _$ErrorTerritoriesManagerStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorTerritoriesManagerStateCopyWithImpl<$Res>
    implements $ErrorTerritoriesManagerStateCopyWith<$Res> {
  _$ErrorTerritoriesManagerStateCopyWithImpl(this._self, this._then);

  final ErrorTerritoriesManagerState _self;
  final $Res Function(ErrorTerritoriesManagerState) _then;

/// Create a copy of TerritoriesManagerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorTerritoriesManagerState(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
