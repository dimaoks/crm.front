// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'object_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ObjectEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObjectEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ObjectEvent()';
}


}

/// @nodoc
class $ObjectEventCopyWith<$Res>  {
$ObjectEventCopyWith(ObjectEvent _, $Res Function(ObjectEvent) __);
}


/// Adds pattern-matching-related methods to [ObjectEvent].
extension ObjectEventPatterns on ObjectEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FetchObjectEvent value)?  fetch,TResult Function( SelectMenuItemEvent value)?  selectMenuItem,TResult Function( SelectFieldEvent value)?  selectField,TResult Function( DeleteFieldEvent value)?  deleteField,TResult Function( DeployFieldEvent value)?  deployField,TResult Function( UpdateLabelEvent value)?  updateLabel,TResult Function( UpdateDescriptionEvent value)?  updateDescription,TResult Function( CancelSettingsChangesEvent value)?  cancelSettingsChanges,TResult Function( SaveSettingsEvent value)?  saveSettings,TResult Function( CreateObjectEvent value)?  createObject,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FetchObjectEvent() when fetch != null:
return fetch(_that);case SelectMenuItemEvent() when selectMenuItem != null:
return selectMenuItem(_that);case SelectFieldEvent() when selectField != null:
return selectField(_that);case DeleteFieldEvent() when deleteField != null:
return deleteField(_that);case DeployFieldEvent() when deployField != null:
return deployField(_that);case UpdateLabelEvent() when updateLabel != null:
return updateLabel(_that);case UpdateDescriptionEvent() when updateDescription != null:
return updateDescription(_that);case CancelSettingsChangesEvent() when cancelSettingsChanges != null:
return cancelSettingsChanges(_that);case SaveSettingsEvent() when saveSettings != null:
return saveSettings(_that);case CreateObjectEvent() when createObject != null:
return createObject(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FetchObjectEvent value)  fetch,required TResult Function( SelectMenuItemEvent value)  selectMenuItem,required TResult Function( SelectFieldEvent value)  selectField,required TResult Function( DeleteFieldEvent value)  deleteField,required TResult Function( DeployFieldEvent value)  deployField,required TResult Function( UpdateLabelEvent value)  updateLabel,required TResult Function( UpdateDescriptionEvent value)  updateDescription,required TResult Function( CancelSettingsChangesEvent value)  cancelSettingsChanges,required TResult Function( SaveSettingsEvent value)  saveSettings,required TResult Function( CreateObjectEvent value)  createObject,}){
final _that = this;
switch (_that) {
case FetchObjectEvent():
return fetch(_that);case SelectMenuItemEvent():
return selectMenuItem(_that);case SelectFieldEvent():
return selectField(_that);case DeleteFieldEvent():
return deleteField(_that);case DeployFieldEvent():
return deployField(_that);case UpdateLabelEvent():
return updateLabel(_that);case UpdateDescriptionEvent():
return updateDescription(_that);case CancelSettingsChangesEvent():
return cancelSettingsChanges(_that);case SaveSettingsEvent():
return saveSettings(_that);case CreateObjectEvent():
return createObject(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FetchObjectEvent value)?  fetch,TResult? Function( SelectMenuItemEvent value)?  selectMenuItem,TResult? Function( SelectFieldEvent value)?  selectField,TResult? Function( DeleteFieldEvent value)?  deleteField,TResult? Function( DeployFieldEvent value)?  deployField,TResult? Function( UpdateLabelEvent value)?  updateLabel,TResult? Function( UpdateDescriptionEvent value)?  updateDescription,TResult? Function( CancelSettingsChangesEvent value)?  cancelSettingsChanges,TResult? Function( SaveSettingsEvent value)?  saveSettings,TResult? Function( CreateObjectEvent value)?  createObject,}){
final _that = this;
switch (_that) {
case FetchObjectEvent() when fetch != null:
return fetch(_that);case SelectMenuItemEvent() when selectMenuItem != null:
return selectMenuItem(_that);case SelectFieldEvent() when selectField != null:
return selectField(_that);case DeleteFieldEvent() when deleteField != null:
return deleteField(_that);case DeployFieldEvent() when deployField != null:
return deployField(_that);case UpdateLabelEvent() when updateLabel != null:
return updateLabel(_that);case UpdateDescriptionEvent() when updateDescription != null:
return updateDescription(_that);case CancelSettingsChangesEvent() when cancelSettingsChanges != null:
return cancelSettingsChanges(_that);case SaveSettingsEvent() when saveSettings != null:
return saveSettings(_that);case CreateObjectEvent() when createObject != null:
return createObject(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? objectApiName)?  fetch,TResult Function( ObjectMenuItem menuItem)?  selectMenuItem,TResult Function( FieldMetadata field)?  selectField,TResult Function( FieldMetadata field)?  deleteField,TResult Function( FieldConfiguration field,  DeployAction action)?  deployField,TResult Function( String label)?  updateLabel,TResult Function( String description)?  updateDescription,TResult Function()?  cancelSettingsChanges,TResult Function()?  saveSettings,TResult Function()?  createObject,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FetchObjectEvent() when fetch != null:
return fetch(_that.objectApiName);case SelectMenuItemEvent() when selectMenuItem != null:
return selectMenuItem(_that.menuItem);case SelectFieldEvent() when selectField != null:
return selectField(_that.field);case DeleteFieldEvent() when deleteField != null:
return deleteField(_that.field);case DeployFieldEvent() when deployField != null:
return deployField(_that.field,_that.action);case UpdateLabelEvent() when updateLabel != null:
return updateLabel(_that.label);case UpdateDescriptionEvent() when updateDescription != null:
return updateDescription(_that.description);case CancelSettingsChangesEvent() when cancelSettingsChanges != null:
return cancelSettingsChanges();case SaveSettingsEvent() when saveSettings != null:
return saveSettings();case CreateObjectEvent() when createObject != null:
return createObject();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? objectApiName)  fetch,required TResult Function( ObjectMenuItem menuItem)  selectMenuItem,required TResult Function( FieldMetadata field)  selectField,required TResult Function( FieldMetadata field)  deleteField,required TResult Function( FieldConfiguration field,  DeployAction action)  deployField,required TResult Function( String label)  updateLabel,required TResult Function( String description)  updateDescription,required TResult Function()  cancelSettingsChanges,required TResult Function()  saveSettings,required TResult Function()  createObject,}) {final _that = this;
switch (_that) {
case FetchObjectEvent():
return fetch(_that.objectApiName);case SelectMenuItemEvent():
return selectMenuItem(_that.menuItem);case SelectFieldEvent():
return selectField(_that.field);case DeleteFieldEvent():
return deleteField(_that.field);case DeployFieldEvent():
return deployField(_that.field,_that.action);case UpdateLabelEvent():
return updateLabel(_that.label);case UpdateDescriptionEvent():
return updateDescription(_that.description);case CancelSettingsChangesEvent():
return cancelSettingsChanges();case SaveSettingsEvent():
return saveSettings();case CreateObjectEvent():
return createObject();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? objectApiName)?  fetch,TResult? Function( ObjectMenuItem menuItem)?  selectMenuItem,TResult? Function( FieldMetadata field)?  selectField,TResult? Function( FieldMetadata field)?  deleteField,TResult? Function( FieldConfiguration field,  DeployAction action)?  deployField,TResult? Function( String label)?  updateLabel,TResult? Function( String description)?  updateDescription,TResult? Function()?  cancelSettingsChanges,TResult? Function()?  saveSettings,TResult? Function()?  createObject,}) {final _that = this;
switch (_that) {
case FetchObjectEvent() when fetch != null:
return fetch(_that.objectApiName);case SelectMenuItemEvent() when selectMenuItem != null:
return selectMenuItem(_that.menuItem);case SelectFieldEvent() when selectField != null:
return selectField(_that.field);case DeleteFieldEvent() when deleteField != null:
return deleteField(_that.field);case DeployFieldEvent() when deployField != null:
return deployField(_that.field,_that.action);case UpdateLabelEvent() when updateLabel != null:
return updateLabel(_that.label);case UpdateDescriptionEvent() when updateDescription != null:
return updateDescription(_that.description);case CancelSettingsChangesEvent() when cancelSettingsChanges != null:
return cancelSettingsChanges();case SaveSettingsEvent() when saveSettings != null:
return saveSettings();case CreateObjectEvent() when createObject != null:
return createObject();case _:
  return null;

}
}

}

/// @nodoc


class FetchObjectEvent implements ObjectEvent {
  const FetchObjectEvent({required this.objectApiName});
  

 final  String? objectApiName;

/// Create a copy of ObjectEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FetchObjectEventCopyWith<FetchObjectEvent> get copyWith => _$FetchObjectEventCopyWithImpl<FetchObjectEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchObjectEvent&&(identical(other.objectApiName, objectApiName) || other.objectApiName == objectApiName));
}


@override
int get hashCode => Object.hash(runtimeType,objectApiName);

@override
String toString() {
  return 'ObjectEvent.fetch(objectApiName: $objectApiName)';
}


}

/// @nodoc
abstract mixin class $FetchObjectEventCopyWith<$Res> implements $ObjectEventCopyWith<$Res> {
  factory $FetchObjectEventCopyWith(FetchObjectEvent value, $Res Function(FetchObjectEvent) _then) = _$FetchObjectEventCopyWithImpl;
@useResult
$Res call({
 String? objectApiName
});




}
/// @nodoc
class _$FetchObjectEventCopyWithImpl<$Res>
    implements $FetchObjectEventCopyWith<$Res> {
  _$FetchObjectEventCopyWithImpl(this._self, this._then);

  final FetchObjectEvent _self;
  final $Res Function(FetchObjectEvent) _then;

/// Create a copy of ObjectEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? objectApiName = freezed,}) {
  return _then(FetchObjectEvent(
objectApiName: freezed == objectApiName ? _self.objectApiName : objectApiName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class SelectMenuItemEvent implements ObjectEvent {
  const SelectMenuItemEvent({required this.menuItem});
  

 final  ObjectMenuItem menuItem;

/// Create a copy of ObjectEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectMenuItemEventCopyWith<SelectMenuItemEvent> get copyWith => _$SelectMenuItemEventCopyWithImpl<SelectMenuItemEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectMenuItemEvent&&(identical(other.menuItem, menuItem) || other.menuItem == menuItem));
}


@override
int get hashCode => Object.hash(runtimeType,menuItem);

@override
String toString() {
  return 'ObjectEvent.selectMenuItem(menuItem: $menuItem)';
}


}

/// @nodoc
abstract mixin class $SelectMenuItemEventCopyWith<$Res> implements $ObjectEventCopyWith<$Res> {
  factory $SelectMenuItemEventCopyWith(SelectMenuItemEvent value, $Res Function(SelectMenuItemEvent) _then) = _$SelectMenuItemEventCopyWithImpl;
@useResult
$Res call({
 ObjectMenuItem menuItem
});




}
/// @nodoc
class _$SelectMenuItemEventCopyWithImpl<$Res>
    implements $SelectMenuItemEventCopyWith<$Res> {
  _$SelectMenuItemEventCopyWithImpl(this._self, this._then);

  final SelectMenuItemEvent _self;
  final $Res Function(SelectMenuItemEvent) _then;

/// Create a copy of ObjectEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? menuItem = null,}) {
  return _then(SelectMenuItemEvent(
menuItem: null == menuItem ? _self.menuItem : menuItem // ignore: cast_nullable_to_non_nullable
as ObjectMenuItem,
  ));
}


}

/// @nodoc


class SelectFieldEvent implements ObjectEvent {
  const SelectFieldEvent({required this.field});
  

 final  FieldMetadata field;

/// Create a copy of ObjectEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectFieldEventCopyWith<SelectFieldEvent> get copyWith => _$SelectFieldEventCopyWithImpl<SelectFieldEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectFieldEvent&&(identical(other.field, field) || other.field == field));
}


@override
int get hashCode => Object.hash(runtimeType,field);

@override
String toString() {
  return 'ObjectEvent.selectField(field: $field)';
}


}

/// @nodoc
abstract mixin class $SelectFieldEventCopyWith<$Res> implements $ObjectEventCopyWith<$Res> {
  factory $SelectFieldEventCopyWith(SelectFieldEvent value, $Res Function(SelectFieldEvent) _then) = _$SelectFieldEventCopyWithImpl;
@useResult
$Res call({
 FieldMetadata field
});


$FieldMetadataCopyWith<$Res> get field;

}
/// @nodoc
class _$SelectFieldEventCopyWithImpl<$Res>
    implements $SelectFieldEventCopyWith<$Res> {
  _$SelectFieldEventCopyWithImpl(this._self, this._then);

  final SelectFieldEvent _self;
  final $Res Function(SelectFieldEvent) _then;

/// Create a copy of ObjectEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field = null,}) {
  return _then(SelectFieldEvent(
field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as FieldMetadata,
  ));
}

/// Create a copy of ObjectEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FieldMetadataCopyWith<$Res> get field {
  
  return $FieldMetadataCopyWith<$Res>(_self.field, (value) {
    return _then(_self.copyWith(field: value));
  });
}
}

/// @nodoc


class DeleteFieldEvent implements ObjectEvent {
  const DeleteFieldEvent({required this.field});
  

 final  FieldMetadata field;

/// Create a copy of ObjectEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteFieldEventCopyWith<DeleteFieldEvent> get copyWith => _$DeleteFieldEventCopyWithImpl<DeleteFieldEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteFieldEvent&&(identical(other.field, field) || other.field == field));
}


@override
int get hashCode => Object.hash(runtimeType,field);

@override
String toString() {
  return 'ObjectEvent.deleteField(field: $field)';
}


}

/// @nodoc
abstract mixin class $DeleteFieldEventCopyWith<$Res> implements $ObjectEventCopyWith<$Res> {
  factory $DeleteFieldEventCopyWith(DeleteFieldEvent value, $Res Function(DeleteFieldEvent) _then) = _$DeleteFieldEventCopyWithImpl;
@useResult
$Res call({
 FieldMetadata field
});


$FieldMetadataCopyWith<$Res> get field;

}
/// @nodoc
class _$DeleteFieldEventCopyWithImpl<$Res>
    implements $DeleteFieldEventCopyWith<$Res> {
  _$DeleteFieldEventCopyWithImpl(this._self, this._then);

  final DeleteFieldEvent _self;
  final $Res Function(DeleteFieldEvent) _then;

/// Create a copy of ObjectEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field = null,}) {
  return _then(DeleteFieldEvent(
field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as FieldMetadata,
  ));
}

/// Create a copy of ObjectEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FieldMetadataCopyWith<$Res> get field {
  
  return $FieldMetadataCopyWith<$Res>(_self.field, (value) {
    return _then(_self.copyWith(field: value));
  });
}
}

/// @nodoc


class DeployFieldEvent implements ObjectEvent {
  const DeployFieldEvent({required this.field, required this.action});
  

 final  FieldConfiguration field;
 final  DeployAction action;

/// Create a copy of ObjectEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeployFieldEventCopyWith<DeployFieldEvent> get copyWith => _$DeployFieldEventCopyWithImpl<DeployFieldEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeployFieldEvent&&(identical(other.field, field) || other.field == field)&&(identical(other.action, action) || other.action == action));
}


@override
int get hashCode => Object.hash(runtimeType,field,action);

@override
String toString() {
  return 'ObjectEvent.deployField(field: $field, action: $action)';
}


}

/// @nodoc
abstract mixin class $DeployFieldEventCopyWith<$Res> implements $ObjectEventCopyWith<$Res> {
  factory $DeployFieldEventCopyWith(DeployFieldEvent value, $Res Function(DeployFieldEvent) _then) = _$DeployFieldEventCopyWithImpl;
@useResult
$Res call({
 FieldConfiguration field, DeployAction action
});


$FieldConfigurationCopyWith<$Res> get field;

}
/// @nodoc
class _$DeployFieldEventCopyWithImpl<$Res>
    implements $DeployFieldEventCopyWith<$Res> {
  _$DeployFieldEventCopyWithImpl(this._self, this._then);

  final DeployFieldEvent _self;
  final $Res Function(DeployFieldEvent) _then;

/// Create a copy of ObjectEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field = null,Object? action = null,}) {
  return _then(DeployFieldEvent(
field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as FieldConfiguration,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as DeployAction,
  ));
}

/// Create a copy of ObjectEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FieldConfigurationCopyWith<$Res> get field {
  
  return $FieldConfigurationCopyWith<$Res>(_self.field, (value) {
    return _then(_self.copyWith(field: value));
  });
}
}

/// @nodoc


class UpdateLabelEvent implements ObjectEvent {
  const UpdateLabelEvent({required this.label});
  

 final  String label;

/// Create a copy of ObjectEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateLabelEventCopyWith<UpdateLabelEvent> get copyWith => _$UpdateLabelEventCopyWithImpl<UpdateLabelEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateLabelEvent&&(identical(other.label, label) || other.label == label));
}


@override
int get hashCode => Object.hash(runtimeType,label);

@override
String toString() {
  return 'ObjectEvent.updateLabel(label: $label)';
}


}

/// @nodoc
abstract mixin class $UpdateLabelEventCopyWith<$Res> implements $ObjectEventCopyWith<$Res> {
  factory $UpdateLabelEventCopyWith(UpdateLabelEvent value, $Res Function(UpdateLabelEvent) _then) = _$UpdateLabelEventCopyWithImpl;
@useResult
$Res call({
 String label
});




}
/// @nodoc
class _$UpdateLabelEventCopyWithImpl<$Res>
    implements $UpdateLabelEventCopyWith<$Res> {
  _$UpdateLabelEventCopyWithImpl(this._self, this._then);

  final UpdateLabelEvent _self;
  final $Res Function(UpdateLabelEvent) _then;

/// Create a copy of ObjectEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? label = null,}) {
  return _then(UpdateLabelEvent(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateDescriptionEvent implements ObjectEvent {
  const UpdateDescriptionEvent({required this.description});
  

 final  String description;

/// Create a copy of ObjectEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateDescriptionEventCopyWith<UpdateDescriptionEvent> get copyWith => _$UpdateDescriptionEventCopyWithImpl<UpdateDescriptionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateDescriptionEvent&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,description);

@override
String toString() {
  return 'ObjectEvent.updateDescription(description: $description)';
}


}

/// @nodoc
abstract mixin class $UpdateDescriptionEventCopyWith<$Res> implements $ObjectEventCopyWith<$Res> {
  factory $UpdateDescriptionEventCopyWith(UpdateDescriptionEvent value, $Res Function(UpdateDescriptionEvent) _then) = _$UpdateDescriptionEventCopyWithImpl;
@useResult
$Res call({
 String description
});




}
/// @nodoc
class _$UpdateDescriptionEventCopyWithImpl<$Res>
    implements $UpdateDescriptionEventCopyWith<$Res> {
  _$UpdateDescriptionEventCopyWithImpl(this._self, this._then);

  final UpdateDescriptionEvent _self;
  final $Res Function(UpdateDescriptionEvent) _then;

/// Create a copy of ObjectEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? description = null,}) {
  return _then(UpdateDescriptionEvent(
description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CancelSettingsChangesEvent implements ObjectEvent {
  const CancelSettingsChangesEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CancelSettingsChangesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ObjectEvent.cancelSettingsChanges()';
}


}




/// @nodoc


class SaveSettingsEvent implements ObjectEvent {
  const SaveSettingsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveSettingsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ObjectEvent.saveSettings()';
}


}




/// @nodoc


class CreateObjectEvent implements ObjectEvent {
  const CreateObjectEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateObjectEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ObjectEvent.createObject()';
}


}




// dart format on
