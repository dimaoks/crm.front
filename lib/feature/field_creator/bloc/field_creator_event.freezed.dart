// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'field_creator_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FieldCreatorEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FieldCreatorEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FieldCreatorEvent()';
}


}

/// @nodoc
class $FieldCreatorEventCopyWith<$Res>  {
$FieldCreatorEventCopyWith(FieldCreatorEvent _, $Res Function(FieldCreatorEvent) __);
}


/// Adds pattern-matching-related methods to [FieldCreatorEvent].
extension FieldCreatorEventPatterns on FieldCreatorEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FetchFieldCreatorEvent value)?  fetch,TResult Function( SelectFieldTypeEvent value)?  selectFieldType,TResult Function( EditFieldConfigurationEvent value)?  editFieldConfiguration,TResult Function( EditSelectedFieldEvent value)?  editSelectedField,TResult Function( GoToSecurityEvent value)?  goToSecurity,TResult Function( UpdateLabelEvent value)?  updateLabel,TResult Function( UpdateDescriptionEvent value)?  updateDescription,TResult Function( ToggleFieldRequiredEvent value)?  toggleFieldRequired,TResult Function( ToggleDefaultValueEvent value)?  toggleDefaultValue,TResult Function( ToggleUniqueEvent value)?  toggleUnique,TResult Function( UpdateMaxLengthEvent value)?  updateMaxLength,TResult Function( UpdateMinValueEvent value)?  updateMinValue,TResult Function( ToggleReadPermissionEvent value)?  toggleReadPermission,TResult Function( ToggleWritePermissionEvent value)?  toggleWritePermission,TResult Function( FetchTargetObjectsEvent value)?  fetchTargetObjects,TResult Function( UpdateTargetObjectEvent value)?  updateTargetObject,TResult Function( UpdateOnDeleteActionEvent value)?  updateOnDeleteAction,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FetchFieldCreatorEvent() when fetch != null:
return fetch(_that);case SelectFieldTypeEvent() when selectFieldType != null:
return selectFieldType(_that);case EditFieldConfigurationEvent() when editFieldConfiguration != null:
return editFieldConfiguration(_that);case EditSelectedFieldEvent() when editSelectedField != null:
return editSelectedField(_that);case GoToSecurityEvent() when goToSecurity != null:
return goToSecurity(_that);case UpdateLabelEvent() when updateLabel != null:
return updateLabel(_that);case UpdateDescriptionEvent() when updateDescription != null:
return updateDescription(_that);case ToggleFieldRequiredEvent() when toggleFieldRequired != null:
return toggleFieldRequired(_that);case ToggleDefaultValueEvent() when toggleDefaultValue != null:
return toggleDefaultValue(_that);case ToggleUniqueEvent() when toggleUnique != null:
return toggleUnique(_that);case UpdateMaxLengthEvent() when updateMaxLength != null:
return updateMaxLength(_that);case UpdateMinValueEvent() when updateMinValue != null:
return updateMinValue(_that);case ToggleReadPermissionEvent() when toggleReadPermission != null:
return toggleReadPermission(_that);case ToggleWritePermissionEvent() when toggleWritePermission != null:
return toggleWritePermission(_that);case FetchTargetObjectsEvent() when fetchTargetObjects != null:
return fetchTargetObjects(_that);case UpdateTargetObjectEvent() when updateTargetObject != null:
return updateTargetObject(_that);case UpdateOnDeleteActionEvent() when updateOnDeleteAction != null:
return updateOnDeleteAction(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FetchFieldCreatorEvent value)  fetch,required TResult Function( SelectFieldTypeEvent value)  selectFieldType,required TResult Function( EditFieldConfigurationEvent value)  editFieldConfiguration,required TResult Function( EditSelectedFieldEvent value)  editSelectedField,required TResult Function( GoToSecurityEvent value)  goToSecurity,required TResult Function( UpdateLabelEvent value)  updateLabel,required TResult Function( UpdateDescriptionEvent value)  updateDescription,required TResult Function( ToggleFieldRequiredEvent value)  toggleFieldRequired,required TResult Function( ToggleDefaultValueEvent value)  toggleDefaultValue,required TResult Function( ToggleUniqueEvent value)  toggleUnique,required TResult Function( UpdateMaxLengthEvent value)  updateMaxLength,required TResult Function( UpdateMinValueEvent value)  updateMinValue,required TResult Function( ToggleReadPermissionEvent value)  toggleReadPermission,required TResult Function( ToggleWritePermissionEvent value)  toggleWritePermission,required TResult Function( FetchTargetObjectsEvent value)  fetchTargetObjects,required TResult Function( UpdateTargetObjectEvent value)  updateTargetObject,required TResult Function( UpdateOnDeleteActionEvent value)  updateOnDeleteAction,}){
final _that = this;
switch (_that) {
case FetchFieldCreatorEvent():
return fetch(_that);case SelectFieldTypeEvent():
return selectFieldType(_that);case EditFieldConfigurationEvent():
return editFieldConfiguration(_that);case EditSelectedFieldEvent():
return editSelectedField(_that);case GoToSecurityEvent():
return goToSecurity(_that);case UpdateLabelEvent():
return updateLabel(_that);case UpdateDescriptionEvent():
return updateDescription(_that);case ToggleFieldRequiredEvent():
return toggleFieldRequired(_that);case ToggleDefaultValueEvent():
return toggleDefaultValue(_that);case ToggleUniqueEvent():
return toggleUnique(_that);case UpdateMaxLengthEvent():
return updateMaxLength(_that);case UpdateMinValueEvent():
return updateMinValue(_that);case ToggleReadPermissionEvent():
return toggleReadPermission(_that);case ToggleWritePermissionEvent():
return toggleWritePermission(_that);case FetchTargetObjectsEvent():
return fetchTargetObjects(_that);case UpdateTargetObjectEvent():
return updateTargetObject(_that);case UpdateOnDeleteActionEvent():
return updateOnDeleteAction(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FetchFieldCreatorEvent value)?  fetch,TResult? Function( SelectFieldTypeEvent value)?  selectFieldType,TResult? Function( EditFieldConfigurationEvent value)?  editFieldConfiguration,TResult? Function( EditSelectedFieldEvent value)?  editSelectedField,TResult? Function( GoToSecurityEvent value)?  goToSecurity,TResult? Function( UpdateLabelEvent value)?  updateLabel,TResult? Function( UpdateDescriptionEvent value)?  updateDescription,TResult? Function( ToggleFieldRequiredEvent value)?  toggleFieldRequired,TResult? Function( ToggleDefaultValueEvent value)?  toggleDefaultValue,TResult? Function( ToggleUniqueEvent value)?  toggleUnique,TResult? Function( UpdateMaxLengthEvent value)?  updateMaxLength,TResult? Function( UpdateMinValueEvent value)?  updateMinValue,TResult? Function( ToggleReadPermissionEvent value)?  toggleReadPermission,TResult? Function( ToggleWritePermissionEvent value)?  toggleWritePermission,TResult? Function( FetchTargetObjectsEvent value)?  fetchTargetObjects,TResult? Function( UpdateTargetObjectEvent value)?  updateTargetObject,TResult? Function( UpdateOnDeleteActionEvent value)?  updateOnDeleteAction,}){
final _that = this;
switch (_that) {
case FetchFieldCreatorEvent() when fetch != null:
return fetch(_that);case SelectFieldTypeEvent() when selectFieldType != null:
return selectFieldType(_that);case EditFieldConfigurationEvent() when editFieldConfiguration != null:
return editFieldConfiguration(_that);case EditSelectedFieldEvent() when editSelectedField != null:
return editSelectedField(_that);case GoToSecurityEvent() when goToSecurity != null:
return goToSecurity(_that);case UpdateLabelEvent() when updateLabel != null:
return updateLabel(_that);case UpdateDescriptionEvent() when updateDescription != null:
return updateDescription(_that);case ToggleFieldRequiredEvent() when toggleFieldRequired != null:
return toggleFieldRequired(_that);case ToggleDefaultValueEvent() when toggleDefaultValue != null:
return toggleDefaultValue(_that);case ToggleUniqueEvent() when toggleUnique != null:
return toggleUnique(_that);case UpdateMaxLengthEvent() when updateMaxLength != null:
return updateMaxLength(_that);case UpdateMinValueEvent() when updateMinValue != null:
return updateMinValue(_that);case ToggleReadPermissionEvent() when toggleReadPermission != null:
return toggleReadPermission(_that);case ToggleWritePermissionEvent() when toggleWritePermission != null:
return toggleWritePermission(_that);case FetchTargetObjectsEvent() when fetchTargetObjects != null:
return fetchTargetObjects(_that);case UpdateTargetObjectEvent() when updateTargetObject != null:
return updateTargetObject(_that);case UpdateOnDeleteActionEvent() when updateOnDeleteAction != null:
return updateOnDeleteAction(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetch,TResult Function( FieldType fieldType)?  selectFieldType,TResult Function()?  editFieldConfiguration,TResult Function()?  editSelectedField,TResult Function()?  goToSecurity,TResult Function( String label)?  updateLabel,TResult Function( String description)?  updateDescription,TResult Function()?  toggleFieldRequired,TResult Function()?  toggleDefaultValue,TResult Function()?  toggleUnique,TResult Function( String maxLength)?  updateMaxLength,TResult Function( String minValue)?  updateMinValue,TResult Function( String permissionId)?  toggleReadPermission,TResult Function( String permissionId)?  toggleWritePermission,TResult Function()?  fetchTargetObjects,TResult Function( ObjectMetadata targetObject)?  updateTargetObject,TResult Function( OnDeleteAction onDeleteAction)?  updateOnDeleteAction,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FetchFieldCreatorEvent() when fetch != null:
return fetch();case SelectFieldTypeEvent() when selectFieldType != null:
return selectFieldType(_that.fieldType);case EditFieldConfigurationEvent() when editFieldConfiguration != null:
return editFieldConfiguration();case EditSelectedFieldEvent() when editSelectedField != null:
return editSelectedField();case GoToSecurityEvent() when goToSecurity != null:
return goToSecurity();case UpdateLabelEvent() when updateLabel != null:
return updateLabel(_that.label);case UpdateDescriptionEvent() when updateDescription != null:
return updateDescription(_that.description);case ToggleFieldRequiredEvent() when toggleFieldRequired != null:
return toggleFieldRequired();case ToggleDefaultValueEvent() when toggleDefaultValue != null:
return toggleDefaultValue();case ToggleUniqueEvent() when toggleUnique != null:
return toggleUnique();case UpdateMaxLengthEvent() when updateMaxLength != null:
return updateMaxLength(_that.maxLength);case UpdateMinValueEvent() when updateMinValue != null:
return updateMinValue(_that.minValue);case ToggleReadPermissionEvent() when toggleReadPermission != null:
return toggleReadPermission(_that.permissionId);case ToggleWritePermissionEvent() when toggleWritePermission != null:
return toggleWritePermission(_that.permissionId);case FetchTargetObjectsEvent() when fetchTargetObjects != null:
return fetchTargetObjects();case UpdateTargetObjectEvent() when updateTargetObject != null:
return updateTargetObject(_that.targetObject);case UpdateOnDeleteActionEvent() when updateOnDeleteAction != null:
return updateOnDeleteAction(_that.onDeleteAction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetch,required TResult Function( FieldType fieldType)  selectFieldType,required TResult Function()  editFieldConfiguration,required TResult Function()  editSelectedField,required TResult Function()  goToSecurity,required TResult Function( String label)  updateLabel,required TResult Function( String description)  updateDescription,required TResult Function()  toggleFieldRequired,required TResult Function()  toggleDefaultValue,required TResult Function()  toggleUnique,required TResult Function( String maxLength)  updateMaxLength,required TResult Function( String minValue)  updateMinValue,required TResult Function( String permissionId)  toggleReadPermission,required TResult Function( String permissionId)  toggleWritePermission,required TResult Function()  fetchTargetObjects,required TResult Function( ObjectMetadata targetObject)  updateTargetObject,required TResult Function( OnDeleteAction onDeleteAction)  updateOnDeleteAction,}) {final _that = this;
switch (_that) {
case FetchFieldCreatorEvent():
return fetch();case SelectFieldTypeEvent():
return selectFieldType(_that.fieldType);case EditFieldConfigurationEvent():
return editFieldConfiguration();case EditSelectedFieldEvent():
return editSelectedField();case GoToSecurityEvent():
return goToSecurity();case UpdateLabelEvent():
return updateLabel(_that.label);case UpdateDescriptionEvent():
return updateDescription(_that.description);case ToggleFieldRequiredEvent():
return toggleFieldRequired();case ToggleDefaultValueEvent():
return toggleDefaultValue();case ToggleUniqueEvent():
return toggleUnique();case UpdateMaxLengthEvent():
return updateMaxLength(_that.maxLength);case UpdateMinValueEvent():
return updateMinValue(_that.minValue);case ToggleReadPermissionEvent():
return toggleReadPermission(_that.permissionId);case ToggleWritePermissionEvent():
return toggleWritePermission(_that.permissionId);case FetchTargetObjectsEvent():
return fetchTargetObjects();case UpdateTargetObjectEvent():
return updateTargetObject(_that.targetObject);case UpdateOnDeleteActionEvent():
return updateOnDeleteAction(_that.onDeleteAction);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetch,TResult? Function( FieldType fieldType)?  selectFieldType,TResult? Function()?  editFieldConfiguration,TResult? Function()?  editSelectedField,TResult? Function()?  goToSecurity,TResult? Function( String label)?  updateLabel,TResult? Function( String description)?  updateDescription,TResult? Function()?  toggleFieldRequired,TResult? Function()?  toggleDefaultValue,TResult? Function()?  toggleUnique,TResult? Function( String maxLength)?  updateMaxLength,TResult? Function( String minValue)?  updateMinValue,TResult? Function( String permissionId)?  toggleReadPermission,TResult? Function( String permissionId)?  toggleWritePermission,TResult? Function()?  fetchTargetObjects,TResult? Function( ObjectMetadata targetObject)?  updateTargetObject,TResult? Function( OnDeleteAction onDeleteAction)?  updateOnDeleteAction,}) {final _that = this;
switch (_that) {
case FetchFieldCreatorEvent() when fetch != null:
return fetch();case SelectFieldTypeEvent() when selectFieldType != null:
return selectFieldType(_that.fieldType);case EditFieldConfigurationEvent() when editFieldConfiguration != null:
return editFieldConfiguration();case EditSelectedFieldEvent() when editSelectedField != null:
return editSelectedField();case GoToSecurityEvent() when goToSecurity != null:
return goToSecurity();case UpdateLabelEvent() when updateLabel != null:
return updateLabel(_that.label);case UpdateDescriptionEvent() when updateDescription != null:
return updateDescription(_that.description);case ToggleFieldRequiredEvent() when toggleFieldRequired != null:
return toggleFieldRequired();case ToggleDefaultValueEvent() when toggleDefaultValue != null:
return toggleDefaultValue();case ToggleUniqueEvent() when toggleUnique != null:
return toggleUnique();case UpdateMaxLengthEvent() when updateMaxLength != null:
return updateMaxLength(_that.maxLength);case UpdateMinValueEvent() when updateMinValue != null:
return updateMinValue(_that.minValue);case ToggleReadPermissionEvent() when toggleReadPermission != null:
return toggleReadPermission(_that.permissionId);case ToggleWritePermissionEvent() when toggleWritePermission != null:
return toggleWritePermission(_that.permissionId);case FetchTargetObjectsEvent() when fetchTargetObjects != null:
return fetchTargetObjects();case UpdateTargetObjectEvent() when updateTargetObject != null:
return updateTargetObject(_that.targetObject);case UpdateOnDeleteActionEvent() when updateOnDeleteAction != null:
return updateOnDeleteAction(_that.onDeleteAction);case _:
  return null;

}
}

}

/// @nodoc


class FetchFieldCreatorEvent implements FieldCreatorEvent {
  const FetchFieldCreatorEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchFieldCreatorEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FieldCreatorEvent.fetch()';
}


}




/// @nodoc


class SelectFieldTypeEvent implements FieldCreatorEvent {
  const SelectFieldTypeEvent({required this.fieldType});
  

 final  FieldType fieldType;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectFieldTypeEventCopyWith<SelectFieldTypeEvent> get copyWith => _$SelectFieldTypeEventCopyWithImpl<SelectFieldTypeEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectFieldTypeEvent&&(identical(other.fieldType, fieldType) || other.fieldType == fieldType));
}


@override
int get hashCode => Object.hash(runtimeType,fieldType);

@override
String toString() {
  return 'FieldCreatorEvent.selectFieldType(fieldType: $fieldType)';
}


}

/// @nodoc
abstract mixin class $SelectFieldTypeEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $SelectFieldTypeEventCopyWith(SelectFieldTypeEvent value, $Res Function(SelectFieldTypeEvent) _then) = _$SelectFieldTypeEventCopyWithImpl;
@useResult
$Res call({
 FieldType fieldType
});




}
/// @nodoc
class _$SelectFieldTypeEventCopyWithImpl<$Res>
    implements $SelectFieldTypeEventCopyWith<$Res> {
  _$SelectFieldTypeEventCopyWithImpl(this._self, this._then);

  final SelectFieldTypeEvent _self;
  final $Res Function(SelectFieldTypeEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? fieldType = null,}) {
  return _then(SelectFieldTypeEvent(
fieldType: null == fieldType ? _self.fieldType : fieldType // ignore: cast_nullable_to_non_nullable
as FieldType,
  ));
}


}

/// @nodoc


class EditFieldConfigurationEvent implements FieldCreatorEvent {
  const EditFieldConfigurationEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditFieldConfigurationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FieldCreatorEvent.editFieldConfiguration()';
}


}




/// @nodoc


class EditSelectedFieldEvent implements FieldCreatorEvent {
  const EditSelectedFieldEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditSelectedFieldEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FieldCreatorEvent.editSelectedField()';
}


}




/// @nodoc


class GoToSecurityEvent implements FieldCreatorEvent {
  const GoToSecurityEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoToSecurityEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FieldCreatorEvent.goToSecurity()';
}


}




/// @nodoc


class UpdateLabelEvent implements FieldCreatorEvent {
  const UpdateLabelEvent({required this.label});
  

 final  String label;

/// Create a copy of FieldCreatorEvent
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
  return 'FieldCreatorEvent.updateLabel(label: $label)';
}


}

/// @nodoc
abstract mixin class $UpdateLabelEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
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

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? label = null,}) {
  return _then(UpdateLabelEvent(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateDescriptionEvent implements FieldCreatorEvent {
  const UpdateDescriptionEvent({required this.description});
  

 final  String description;

/// Create a copy of FieldCreatorEvent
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
  return 'FieldCreatorEvent.updateDescription(description: $description)';
}


}

/// @nodoc
abstract mixin class $UpdateDescriptionEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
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

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? description = null,}) {
  return _then(UpdateDescriptionEvent(
description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ToggleFieldRequiredEvent implements FieldCreatorEvent {
  const ToggleFieldRequiredEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleFieldRequiredEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FieldCreatorEvent.toggleFieldRequired()';
}


}




/// @nodoc


class ToggleDefaultValueEvent implements FieldCreatorEvent {
  const ToggleDefaultValueEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleDefaultValueEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FieldCreatorEvent.toggleDefaultValue()';
}


}




/// @nodoc


class ToggleUniqueEvent implements FieldCreatorEvent {
  const ToggleUniqueEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleUniqueEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FieldCreatorEvent.toggleUnique()';
}


}




/// @nodoc


class UpdateMaxLengthEvent implements FieldCreatorEvent {
  const UpdateMaxLengthEvent({required this.maxLength});
  

 final  String maxLength;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateMaxLengthEventCopyWith<UpdateMaxLengthEvent> get copyWith => _$UpdateMaxLengthEventCopyWithImpl<UpdateMaxLengthEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateMaxLengthEvent&&(identical(other.maxLength, maxLength) || other.maxLength == maxLength));
}


@override
int get hashCode => Object.hash(runtimeType,maxLength);

@override
String toString() {
  return 'FieldCreatorEvent.updateMaxLength(maxLength: $maxLength)';
}


}

/// @nodoc
abstract mixin class $UpdateMaxLengthEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $UpdateMaxLengthEventCopyWith(UpdateMaxLengthEvent value, $Res Function(UpdateMaxLengthEvent) _then) = _$UpdateMaxLengthEventCopyWithImpl;
@useResult
$Res call({
 String maxLength
});




}
/// @nodoc
class _$UpdateMaxLengthEventCopyWithImpl<$Res>
    implements $UpdateMaxLengthEventCopyWith<$Res> {
  _$UpdateMaxLengthEventCopyWithImpl(this._self, this._then);

  final UpdateMaxLengthEvent _self;
  final $Res Function(UpdateMaxLengthEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? maxLength = null,}) {
  return _then(UpdateMaxLengthEvent(
maxLength: null == maxLength ? _self.maxLength : maxLength // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateMinValueEvent implements FieldCreatorEvent {
  const UpdateMinValueEvent({required this.minValue});
  

 final  String minValue;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateMinValueEventCopyWith<UpdateMinValueEvent> get copyWith => _$UpdateMinValueEventCopyWithImpl<UpdateMinValueEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateMinValueEvent&&(identical(other.minValue, minValue) || other.minValue == minValue));
}


@override
int get hashCode => Object.hash(runtimeType,minValue);

@override
String toString() {
  return 'FieldCreatorEvent.updateMinValue(minValue: $minValue)';
}


}

/// @nodoc
abstract mixin class $UpdateMinValueEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $UpdateMinValueEventCopyWith(UpdateMinValueEvent value, $Res Function(UpdateMinValueEvent) _then) = _$UpdateMinValueEventCopyWithImpl;
@useResult
$Res call({
 String minValue
});




}
/// @nodoc
class _$UpdateMinValueEventCopyWithImpl<$Res>
    implements $UpdateMinValueEventCopyWith<$Res> {
  _$UpdateMinValueEventCopyWithImpl(this._self, this._then);

  final UpdateMinValueEvent _self;
  final $Res Function(UpdateMinValueEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? minValue = null,}) {
  return _then(UpdateMinValueEvent(
minValue: null == minValue ? _self.minValue : minValue // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ToggleReadPermissionEvent implements FieldCreatorEvent {
  const ToggleReadPermissionEvent(this.permissionId);
  

 final  String permissionId;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToggleReadPermissionEventCopyWith<ToggleReadPermissionEvent> get copyWith => _$ToggleReadPermissionEventCopyWithImpl<ToggleReadPermissionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleReadPermissionEvent&&(identical(other.permissionId, permissionId) || other.permissionId == permissionId));
}


@override
int get hashCode => Object.hash(runtimeType,permissionId);

@override
String toString() {
  return 'FieldCreatorEvent.toggleReadPermission(permissionId: $permissionId)';
}


}

/// @nodoc
abstract mixin class $ToggleReadPermissionEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $ToggleReadPermissionEventCopyWith(ToggleReadPermissionEvent value, $Res Function(ToggleReadPermissionEvent) _then) = _$ToggleReadPermissionEventCopyWithImpl;
@useResult
$Res call({
 String permissionId
});




}
/// @nodoc
class _$ToggleReadPermissionEventCopyWithImpl<$Res>
    implements $ToggleReadPermissionEventCopyWith<$Res> {
  _$ToggleReadPermissionEventCopyWithImpl(this._self, this._then);

  final ToggleReadPermissionEvent _self;
  final $Res Function(ToggleReadPermissionEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? permissionId = null,}) {
  return _then(ToggleReadPermissionEvent(
null == permissionId ? _self.permissionId : permissionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ToggleWritePermissionEvent implements FieldCreatorEvent {
  const ToggleWritePermissionEvent(this.permissionId);
  

 final  String permissionId;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToggleWritePermissionEventCopyWith<ToggleWritePermissionEvent> get copyWith => _$ToggleWritePermissionEventCopyWithImpl<ToggleWritePermissionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleWritePermissionEvent&&(identical(other.permissionId, permissionId) || other.permissionId == permissionId));
}


@override
int get hashCode => Object.hash(runtimeType,permissionId);

@override
String toString() {
  return 'FieldCreatorEvent.toggleWritePermission(permissionId: $permissionId)';
}


}

/// @nodoc
abstract mixin class $ToggleWritePermissionEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $ToggleWritePermissionEventCopyWith(ToggleWritePermissionEvent value, $Res Function(ToggleWritePermissionEvent) _then) = _$ToggleWritePermissionEventCopyWithImpl;
@useResult
$Res call({
 String permissionId
});




}
/// @nodoc
class _$ToggleWritePermissionEventCopyWithImpl<$Res>
    implements $ToggleWritePermissionEventCopyWith<$Res> {
  _$ToggleWritePermissionEventCopyWithImpl(this._self, this._then);

  final ToggleWritePermissionEvent _self;
  final $Res Function(ToggleWritePermissionEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? permissionId = null,}) {
  return _then(ToggleWritePermissionEvent(
null == permissionId ? _self.permissionId : permissionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class FetchTargetObjectsEvent implements FieldCreatorEvent {
  const FetchTargetObjectsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchTargetObjectsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FieldCreatorEvent.fetchTargetObjects()';
}


}




/// @nodoc


class UpdateTargetObjectEvent implements FieldCreatorEvent {
  const UpdateTargetObjectEvent({required this.targetObject});
  

 final  ObjectMetadata targetObject;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateTargetObjectEventCopyWith<UpdateTargetObjectEvent> get copyWith => _$UpdateTargetObjectEventCopyWithImpl<UpdateTargetObjectEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateTargetObjectEvent&&(identical(other.targetObject, targetObject) || other.targetObject == targetObject));
}


@override
int get hashCode => Object.hash(runtimeType,targetObject);

@override
String toString() {
  return 'FieldCreatorEvent.updateTargetObject(targetObject: $targetObject)';
}


}

/// @nodoc
abstract mixin class $UpdateTargetObjectEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $UpdateTargetObjectEventCopyWith(UpdateTargetObjectEvent value, $Res Function(UpdateTargetObjectEvent) _then) = _$UpdateTargetObjectEventCopyWithImpl;
@useResult
$Res call({
 ObjectMetadata targetObject
});


$ObjectMetadataCopyWith<$Res> get targetObject;

}
/// @nodoc
class _$UpdateTargetObjectEventCopyWithImpl<$Res>
    implements $UpdateTargetObjectEventCopyWith<$Res> {
  _$UpdateTargetObjectEventCopyWithImpl(this._self, this._then);

  final UpdateTargetObjectEvent _self;
  final $Res Function(UpdateTargetObjectEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? targetObject = null,}) {
  return _then(UpdateTargetObjectEvent(
targetObject: null == targetObject ? _self.targetObject : targetObject // ignore: cast_nullable_to_non_nullable
as ObjectMetadata,
  ));
}

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ObjectMetadataCopyWith<$Res> get targetObject {
  
  return $ObjectMetadataCopyWith<$Res>(_self.targetObject, (value) {
    return _then(_self.copyWith(targetObject: value));
  });
}
}

/// @nodoc


class UpdateOnDeleteActionEvent implements FieldCreatorEvent {
  const UpdateOnDeleteActionEvent({required this.onDeleteAction});
  

 final  OnDeleteAction onDeleteAction;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateOnDeleteActionEventCopyWith<UpdateOnDeleteActionEvent> get copyWith => _$UpdateOnDeleteActionEventCopyWithImpl<UpdateOnDeleteActionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateOnDeleteActionEvent&&(identical(other.onDeleteAction, onDeleteAction) || other.onDeleteAction == onDeleteAction));
}


@override
int get hashCode => Object.hash(runtimeType,onDeleteAction);

@override
String toString() {
  return 'FieldCreatorEvent.updateOnDeleteAction(onDeleteAction: $onDeleteAction)';
}


}

/// @nodoc
abstract mixin class $UpdateOnDeleteActionEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $UpdateOnDeleteActionEventCopyWith(UpdateOnDeleteActionEvent value, $Res Function(UpdateOnDeleteActionEvent) _then) = _$UpdateOnDeleteActionEventCopyWithImpl;
@useResult
$Res call({
 OnDeleteAction onDeleteAction
});




}
/// @nodoc
class _$UpdateOnDeleteActionEventCopyWithImpl<$Res>
    implements $UpdateOnDeleteActionEventCopyWith<$Res> {
  _$UpdateOnDeleteActionEventCopyWithImpl(this._self, this._then);

  final UpdateOnDeleteActionEvent _self;
  final $Res Function(UpdateOnDeleteActionEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? onDeleteAction = null,}) {
  return _then(UpdateOnDeleteActionEvent(
onDeleteAction: null == onDeleteAction ? _self.onDeleteAction : onDeleteAction // ignore: cast_nullable_to_non_nullable
as OnDeleteAction,
  ));
}


}

// dart format on
