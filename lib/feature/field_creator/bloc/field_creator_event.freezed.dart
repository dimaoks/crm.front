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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FetchFieldCreatorEvent value)?  fetch,TResult Function( EditFieldCreatorEvent value)?  edit,TResult Function( SelectFieldTypeEvent value)?  selectFieldType,TResult Function( EditFieldConfigurationEvent value)?  editFieldConfiguration,TResult Function( EditSelectedFieldEvent value)?  editSelectedField,TResult Function( GoToSecurityEvent value)?  goToSecurity,TResult Function( UpdateLabelEvent value)?  updateLabel,TResult Function( UpdateDescriptionEvent value)?  updateDescription,TResult Function( ToggleFieldRequiredEvent value)?  toggleFieldRequired,TResult Function( ToggleDefaultValueEvent value)?  toggleDefaultValue,TResult Function( ToggleUniqueEvent value)?  toggleUnique,TResult Function( UpdateMaxLengthEvent value)?  updateMaxLength,TResult Function( UpdateMinValueEvent value)?  updateMinValue,TResult Function( ToggleReadPermissionEvent value)?  toggleReadPermission,TResult Function( ToggleWritePermissionEvent value)?  toggleWritePermission,TResult Function( FetchTargetObjectsEvent value)?  fetchTargetObjects,TResult Function( UpdateTargetObjectEvent value)?  updateTargetObject,TResult Function( UpdateReferencePolicyEvent value)?  updateReferencePolicy,TResult Function( FetchPicklistsEvent value)?  fetchPicklists,TResult Function( UpdatePicklistEvent value)?  updatePicklist,TResult Function( AddPicklistOptionEvent value)?  addPicklistOption,TResult Function( RemovePicklistOptionEvent value)?  removePicklistOption,TResult Function( UpdateDisplayFormatEvent value)?  updateDisplayFormat,TResult Function( UpdateCurrencyCodeEvent value)?  updateCurrencyCode,TResult Function( UpdatePrecisionEvent value)?  updatePrecision,TResult Function( UpdateScaleEvent value)?  updateScale,TResult Function( SearchPermissionSetsEvent value)?  searchPermissionSets,TResult Function( ChangedSortOrderPermissionSetsEvent value)?  changedSortOrderPermissionSets,TResult Function( ToggleAllReadPermissionsEvent value)?  toggleAllReadPermissions,TResult Function( ToggleAllWritePermissionsEvent value)?  toggleAllWritePermissions,TResult Function( ShowOnlyPermissionWithReadAccessEvent value)?  showOnlyPermissionWithReadAccess,TResult Function( ShowOnlyPermissionWithWriteAccessEvent value)?  showOnlyPermissionWithWriteAccess,TResult Function( RefreshFilteredPermissionsEvent value)?  refreshFilteredPermissions,TResult Function( UpdateIsLabelEvent value)?  updateIsLabel,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FetchFieldCreatorEvent() when fetch != null:
return fetch(_that);case EditFieldCreatorEvent() when edit != null:
return edit(_that);case SelectFieldTypeEvent() when selectFieldType != null:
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
return updateTargetObject(_that);case UpdateReferencePolicyEvent() when updateReferencePolicy != null:
return updateReferencePolicy(_that);case FetchPicklistsEvent() when fetchPicklists != null:
return fetchPicklists(_that);case UpdatePicklistEvent() when updatePicklist != null:
return updatePicklist(_that);case AddPicklistOptionEvent() when addPicklistOption != null:
return addPicklistOption(_that);case RemovePicklistOptionEvent() when removePicklistOption != null:
return removePicklistOption(_that);case UpdateDisplayFormatEvent() when updateDisplayFormat != null:
return updateDisplayFormat(_that);case UpdateCurrencyCodeEvent() when updateCurrencyCode != null:
return updateCurrencyCode(_that);case UpdatePrecisionEvent() when updatePrecision != null:
return updatePrecision(_that);case UpdateScaleEvent() when updateScale != null:
return updateScale(_that);case SearchPermissionSetsEvent() when searchPermissionSets != null:
return searchPermissionSets(_that);case ChangedSortOrderPermissionSetsEvent() when changedSortOrderPermissionSets != null:
return changedSortOrderPermissionSets(_that);case ToggleAllReadPermissionsEvent() when toggleAllReadPermissions != null:
return toggleAllReadPermissions(_that);case ToggleAllWritePermissionsEvent() when toggleAllWritePermissions != null:
return toggleAllWritePermissions(_that);case ShowOnlyPermissionWithReadAccessEvent() when showOnlyPermissionWithReadAccess != null:
return showOnlyPermissionWithReadAccess(_that);case ShowOnlyPermissionWithWriteAccessEvent() when showOnlyPermissionWithWriteAccess != null:
return showOnlyPermissionWithWriteAccess(_that);case RefreshFilteredPermissionsEvent() when refreshFilteredPermissions != null:
return refreshFilteredPermissions(_that);case UpdateIsLabelEvent() when updateIsLabel != null:
return updateIsLabel(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FetchFieldCreatorEvent value)  fetch,required TResult Function( EditFieldCreatorEvent value)  edit,required TResult Function( SelectFieldTypeEvent value)  selectFieldType,required TResult Function( EditFieldConfigurationEvent value)  editFieldConfiguration,required TResult Function( EditSelectedFieldEvent value)  editSelectedField,required TResult Function( GoToSecurityEvent value)  goToSecurity,required TResult Function( UpdateLabelEvent value)  updateLabel,required TResult Function( UpdateDescriptionEvent value)  updateDescription,required TResult Function( ToggleFieldRequiredEvent value)  toggleFieldRequired,required TResult Function( ToggleDefaultValueEvent value)  toggleDefaultValue,required TResult Function( ToggleUniqueEvent value)  toggleUnique,required TResult Function( UpdateMaxLengthEvent value)  updateMaxLength,required TResult Function( UpdateMinValueEvent value)  updateMinValue,required TResult Function( ToggleReadPermissionEvent value)  toggleReadPermission,required TResult Function( ToggleWritePermissionEvent value)  toggleWritePermission,required TResult Function( FetchTargetObjectsEvent value)  fetchTargetObjects,required TResult Function( UpdateTargetObjectEvent value)  updateTargetObject,required TResult Function( UpdateReferencePolicyEvent value)  updateReferencePolicy,required TResult Function( FetchPicklistsEvent value)  fetchPicklists,required TResult Function( UpdatePicklistEvent value)  updatePicklist,required TResult Function( AddPicklistOptionEvent value)  addPicklistOption,required TResult Function( RemovePicklistOptionEvent value)  removePicklistOption,required TResult Function( UpdateDisplayFormatEvent value)  updateDisplayFormat,required TResult Function( UpdateCurrencyCodeEvent value)  updateCurrencyCode,required TResult Function( UpdatePrecisionEvent value)  updatePrecision,required TResult Function( UpdateScaleEvent value)  updateScale,required TResult Function( SearchPermissionSetsEvent value)  searchPermissionSets,required TResult Function( ChangedSortOrderPermissionSetsEvent value)  changedSortOrderPermissionSets,required TResult Function( ToggleAllReadPermissionsEvent value)  toggleAllReadPermissions,required TResult Function( ToggleAllWritePermissionsEvent value)  toggleAllWritePermissions,required TResult Function( ShowOnlyPermissionWithReadAccessEvent value)  showOnlyPermissionWithReadAccess,required TResult Function( ShowOnlyPermissionWithWriteAccessEvent value)  showOnlyPermissionWithWriteAccess,required TResult Function( RefreshFilteredPermissionsEvent value)  refreshFilteredPermissions,required TResult Function( UpdateIsLabelEvent value)  updateIsLabel,}){
final _that = this;
switch (_that) {
case FetchFieldCreatorEvent():
return fetch(_that);case EditFieldCreatorEvent():
return edit(_that);case SelectFieldTypeEvent():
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
return updateTargetObject(_that);case UpdateReferencePolicyEvent():
return updateReferencePolicy(_that);case FetchPicklistsEvent():
return fetchPicklists(_that);case UpdatePicklistEvent():
return updatePicklist(_that);case AddPicklistOptionEvent():
return addPicklistOption(_that);case RemovePicklistOptionEvent():
return removePicklistOption(_that);case UpdateDisplayFormatEvent():
return updateDisplayFormat(_that);case UpdateCurrencyCodeEvent():
return updateCurrencyCode(_that);case UpdatePrecisionEvent():
return updatePrecision(_that);case UpdateScaleEvent():
return updateScale(_that);case SearchPermissionSetsEvent():
return searchPermissionSets(_that);case ChangedSortOrderPermissionSetsEvent():
return changedSortOrderPermissionSets(_that);case ToggleAllReadPermissionsEvent():
return toggleAllReadPermissions(_that);case ToggleAllWritePermissionsEvent():
return toggleAllWritePermissions(_that);case ShowOnlyPermissionWithReadAccessEvent():
return showOnlyPermissionWithReadAccess(_that);case ShowOnlyPermissionWithWriteAccessEvent():
return showOnlyPermissionWithWriteAccess(_that);case RefreshFilteredPermissionsEvent():
return refreshFilteredPermissions(_that);case UpdateIsLabelEvent():
return updateIsLabel(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FetchFieldCreatorEvent value)?  fetch,TResult? Function( EditFieldCreatorEvent value)?  edit,TResult? Function( SelectFieldTypeEvent value)?  selectFieldType,TResult? Function( EditFieldConfigurationEvent value)?  editFieldConfiguration,TResult? Function( EditSelectedFieldEvent value)?  editSelectedField,TResult? Function( GoToSecurityEvent value)?  goToSecurity,TResult? Function( UpdateLabelEvent value)?  updateLabel,TResult? Function( UpdateDescriptionEvent value)?  updateDescription,TResult? Function( ToggleFieldRequiredEvent value)?  toggleFieldRequired,TResult? Function( ToggleDefaultValueEvent value)?  toggleDefaultValue,TResult? Function( ToggleUniqueEvent value)?  toggleUnique,TResult? Function( UpdateMaxLengthEvent value)?  updateMaxLength,TResult? Function( UpdateMinValueEvent value)?  updateMinValue,TResult? Function( ToggleReadPermissionEvent value)?  toggleReadPermission,TResult? Function( ToggleWritePermissionEvent value)?  toggleWritePermission,TResult? Function( FetchTargetObjectsEvent value)?  fetchTargetObjects,TResult? Function( UpdateTargetObjectEvent value)?  updateTargetObject,TResult? Function( UpdateReferencePolicyEvent value)?  updateReferencePolicy,TResult? Function( FetchPicklistsEvent value)?  fetchPicklists,TResult? Function( UpdatePicklistEvent value)?  updatePicklist,TResult? Function( AddPicklistOptionEvent value)?  addPicklistOption,TResult? Function( RemovePicklistOptionEvent value)?  removePicklistOption,TResult? Function( UpdateDisplayFormatEvent value)?  updateDisplayFormat,TResult? Function( UpdateCurrencyCodeEvent value)?  updateCurrencyCode,TResult? Function( UpdatePrecisionEvent value)?  updatePrecision,TResult? Function( UpdateScaleEvent value)?  updateScale,TResult? Function( SearchPermissionSetsEvent value)?  searchPermissionSets,TResult? Function( ChangedSortOrderPermissionSetsEvent value)?  changedSortOrderPermissionSets,TResult? Function( ToggleAllReadPermissionsEvent value)?  toggleAllReadPermissions,TResult? Function( ToggleAllWritePermissionsEvent value)?  toggleAllWritePermissions,TResult? Function( ShowOnlyPermissionWithReadAccessEvent value)?  showOnlyPermissionWithReadAccess,TResult? Function( ShowOnlyPermissionWithWriteAccessEvent value)?  showOnlyPermissionWithWriteAccess,TResult? Function( RefreshFilteredPermissionsEvent value)?  refreshFilteredPermissions,TResult? Function( UpdateIsLabelEvent value)?  updateIsLabel,}){
final _that = this;
switch (_that) {
case FetchFieldCreatorEvent() when fetch != null:
return fetch(_that);case EditFieldCreatorEvent() when edit != null:
return edit(_that);case SelectFieldTypeEvent() when selectFieldType != null:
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
return updateTargetObject(_that);case UpdateReferencePolicyEvent() when updateReferencePolicy != null:
return updateReferencePolicy(_that);case FetchPicklistsEvent() when fetchPicklists != null:
return fetchPicklists(_that);case UpdatePicklistEvent() when updatePicklist != null:
return updatePicklist(_that);case AddPicklistOptionEvent() when addPicklistOption != null:
return addPicklistOption(_that);case RemovePicklistOptionEvent() when removePicklistOption != null:
return removePicklistOption(_that);case UpdateDisplayFormatEvent() when updateDisplayFormat != null:
return updateDisplayFormat(_that);case UpdateCurrencyCodeEvent() when updateCurrencyCode != null:
return updateCurrencyCode(_that);case UpdatePrecisionEvent() when updatePrecision != null:
return updatePrecision(_that);case UpdateScaleEvent() when updateScale != null:
return updateScale(_that);case SearchPermissionSetsEvent() when searchPermissionSets != null:
return searchPermissionSets(_that);case ChangedSortOrderPermissionSetsEvent() when changedSortOrderPermissionSets != null:
return changedSortOrderPermissionSets(_that);case ToggleAllReadPermissionsEvent() when toggleAllReadPermissions != null:
return toggleAllReadPermissions(_that);case ToggleAllWritePermissionsEvent() when toggleAllWritePermissions != null:
return toggleAllWritePermissions(_that);case ShowOnlyPermissionWithReadAccessEvent() when showOnlyPermissionWithReadAccess != null:
return showOnlyPermissionWithReadAccess(_that);case ShowOnlyPermissionWithWriteAccessEvent() when showOnlyPermissionWithWriteAccess != null:
return showOnlyPermissionWithWriteAccess(_that);case RefreshFilteredPermissionsEvent() when refreshFilteredPermissions != null:
return refreshFilteredPermissions(_that);case UpdateIsLabelEvent() when updateIsLabel != null:
return updateIsLabel(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetch,TResult Function( FieldMetadata field)?  edit,TResult Function( FieldSubtype fieldType)?  selectFieldType,TResult Function()?  editFieldConfiguration,TResult Function()?  editSelectedField,TResult Function()?  goToSecurity,TResult Function( String label)?  updateLabel,TResult Function( String description)?  updateDescription,TResult Function()?  toggleFieldRequired,TResult Function()?  toggleDefaultValue,TResult Function()?  toggleUnique,TResult Function( String maxLength)?  updateMaxLength,TResult Function( String minValue)?  updateMinValue,TResult Function( String permissionId)?  toggleReadPermission,TResult Function( String permissionId)?  toggleWritePermission,TResult Function()?  fetchTargetObjects,TResult Function( ObjectMetadata targetObject)?  updateTargetObject,TResult Function( ReferenceTypePolicy policy)?  updateReferencePolicy,TResult Function()?  fetchPicklists,TResult Function( Picklist? picklist)?  updatePicklist,TResult Function( String option)?  addPicklistOption,TResult Function( PicklistOption option)?  removePicklistOption,TResult Function( DisplayFormat displayFormat)?  updateDisplayFormat,TResult Function( CurrencyCode currencyCode)?  updateCurrencyCode,TResult Function( String precision)?  updatePrecision,TResult Function( String scale)?  updateScale,TResult Function( String query)?  searchPermissionSets,TResult Function( SortOrder sortOrder)?  changedSortOrderPermissionSets,TResult Function( bool value)?  toggleAllReadPermissions,TResult Function( bool value)?  toggleAllWritePermissions,TResult Function( bool? value)?  showOnlyPermissionWithReadAccess,TResult Function( bool? value)?  showOnlyPermissionWithWriteAccess,TResult Function()?  refreshFilteredPermissions,TResult Function( bool isLabel)?  updateIsLabel,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FetchFieldCreatorEvent() when fetch != null:
return fetch();case EditFieldCreatorEvent() when edit != null:
return edit(_that.field);case SelectFieldTypeEvent() when selectFieldType != null:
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
return updateTargetObject(_that.targetObject);case UpdateReferencePolicyEvent() when updateReferencePolicy != null:
return updateReferencePolicy(_that.policy);case FetchPicklistsEvent() when fetchPicklists != null:
return fetchPicklists();case UpdatePicklistEvent() when updatePicklist != null:
return updatePicklist(_that.picklist);case AddPicklistOptionEvent() when addPicklistOption != null:
return addPicklistOption(_that.option);case RemovePicklistOptionEvent() when removePicklistOption != null:
return removePicklistOption(_that.option);case UpdateDisplayFormatEvent() when updateDisplayFormat != null:
return updateDisplayFormat(_that.displayFormat);case UpdateCurrencyCodeEvent() when updateCurrencyCode != null:
return updateCurrencyCode(_that.currencyCode);case UpdatePrecisionEvent() when updatePrecision != null:
return updatePrecision(_that.precision);case UpdateScaleEvent() when updateScale != null:
return updateScale(_that.scale);case SearchPermissionSetsEvent() when searchPermissionSets != null:
return searchPermissionSets(_that.query);case ChangedSortOrderPermissionSetsEvent() when changedSortOrderPermissionSets != null:
return changedSortOrderPermissionSets(_that.sortOrder);case ToggleAllReadPermissionsEvent() when toggleAllReadPermissions != null:
return toggleAllReadPermissions(_that.value);case ToggleAllWritePermissionsEvent() when toggleAllWritePermissions != null:
return toggleAllWritePermissions(_that.value);case ShowOnlyPermissionWithReadAccessEvent() when showOnlyPermissionWithReadAccess != null:
return showOnlyPermissionWithReadAccess(_that.value);case ShowOnlyPermissionWithWriteAccessEvent() when showOnlyPermissionWithWriteAccess != null:
return showOnlyPermissionWithWriteAccess(_that.value);case RefreshFilteredPermissionsEvent() when refreshFilteredPermissions != null:
return refreshFilteredPermissions();case UpdateIsLabelEvent() when updateIsLabel != null:
return updateIsLabel(_that.isLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetch,required TResult Function( FieldMetadata field)  edit,required TResult Function( FieldSubtype fieldType)  selectFieldType,required TResult Function()  editFieldConfiguration,required TResult Function()  editSelectedField,required TResult Function()  goToSecurity,required TResult Function( String label)  updateLabel,required TResult Function( String description)  updateDescription,required TResult Function()  toggleFieldRequired,required TResult Function()  toggleDefaultValue,required TResult Function()  toggleUnique,required TResult Function( String maxLength)  updateMaxLength,required TResult Function( String minValue)  updateMinValue,required TResult Function( String permissionId)  toggleReadPermission,required TResult Function( String permissionId)  toggleWritePermission,required TResult Function()  fetchTargetObjects,required TResult Function( ObjectMetadata targetObject)  updateTargetObject,required TResult Function( ReferenceTypePolicy policy)  updateReferencePolicy,required TResult Function()  fetchPicklists,required TResult Function( Picklist? picklist)  updatePicklist,required TResult Function( String option)  addPicklistOption,required TResult Function( PicklistOption option)  removePicklistOption,required TResult Function( DisplayFormat displayFormat)  updateDisplayFormat,required TResult Function( CurrencyCode currencyCode)  updateCurrencyCode,required TResult Function( String precision)  updatePrecision,required TResult Function( String scale)  updateScale,required TResult Function( String query)  searchPermissionSets,required TResult Function( SortOrder sortOrder)  changedSortOrderPermissionSets,required TResult Function( bool value)  toggleAllReadPermissions,required TResult Function( bool value)  toggleAllWritePermissions,required TResult Function( bool? value)  showOnlyPermissionWithReadAccess,required TResult Function( bool? value)  showOnlyPermissionWithWriteAccess,required TResult Function()  refreshFilteredPermissions,required TResult Function( bool isLabel)  updateIsLabel,}) {final _that = this;
switch (_that) {
case FetchFieldCreatorEvent():
return fetch();case EditFieldCreatorEvent():
return edit(_that.field);case SelectFieldTypeEvent():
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
return updateTargetObject(_that.targetObject);case UpdateReferencePolicyEvent():
return updateReferencePolicy(_that.policy);case FetchPicklistsEvent():
return fetchPicklists();case UpdatePicklistEvent():
return updatePicklist(_that.picklist);case AddPicklistOptionEvent():
return addPicklistOption(_that.option);case RemovePicklistOptionEvent():
return removePicklistOption(_that.option);case UpdateDisplayFormatEvent():
return updateDisplayFormat(_that.displayFormat);case UpdateCurrencyCodeEvent():
return updateCurrencyCode(_that.currencyCode);case UpdatePrecisionEvent():
return updatePrecision(_that.precision);case UpdateScaleEvent():
return updateScale(_that.scale);case SearchPermissionSetsEvent():
return searchPermissionSets(_that.query);case ChangedSortOrderPermissionSetsEvent():
return changedSortOrderPermissionSets(_that.sortOrder);case ToggleAllReadPermissionsEvent():
return toggleAllReadPermissions(_that.value);case ToggleAllWritePermissionsEvent():
return toggleAllWritePermissions(_that.value);case ShowOnlyPermissionWithReadAccessEvent():
return showOnlyPermissionWithReadAccess(_that.value);case ShowOnlyPermissionWithWriteAccessEvent():
return showOnlyPermissionWithWriteAccess(_that.value);case RefreshFilteredPermissionsEvent():
return refreshFilteredPermissions();case UpdateIsLabelEvent():
return updateIsLabel(_that.isLabel);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetch,TResult? Function( FieldMetadata field)?  edit,TResult? Function( FieldSubtype fieldType)?  selectFieldType,TResult? Function()?  editFieldConfiguration,TResult? Function()?  editSelectedField,TResult? Function()?  goToSecurity,TResult? Function( String label)?  updateLabel,TResult? Function( String description)?  updateDescription,TResult? Function()?  toggleFieldRequired,TResult? Function()?  toggleDefaultValue,TResult? Function()?  toggleUnique,TResult? Function( String maxLength)?  updateMaxLength,TResult? Function( String minValue)?  updateMinValue,TResult? Function( String permissionId)?  toggleReadPermission,TResult? Function( String permissionId)?  toggleWritePermission,TResult? Function()?  fetchTargetObjects,TResult? Function( ObjectMetadata targetObject)?  updateTargetObject,TResult? Function( ReferenceTypePolicy policy)?  updateReferencePolicy,TResult? Function()?  fetchPicklists,TResult? Function( Picklist? picklist)?  updatePicklist,TResult? Function( String option)?  addPicklistOption,TResult? Function( PicklistOption option)?  removePicklistOption,TResult? Function( DisplayFormat displayFormat)?  updateDisplayFormat,TResult? Function( CurrencyCode currencyCode)?  updateCurrencyCode,TResult? Function( String precision)?  updatePrecision,TResult? Function( String scale)?  updateScale,TResult? Function( String query)?  searchPermissionSets,TResult? Function( SortOrder sortOrder)?  changedSortOrderPermissionSets,TResult? Function( bool value)?  toggleAllReadPermissions,TResult? Function( bool value)?  toggleAllWritePermissions,TResult? Function( bool? value)?  showOnlyPermissionWithReadAccess,TResult? Function( bool? value)?  showOnlyPermissionWithWriteAccess,TResult? Function()?  refreshFilteredPermissions,TResult? Function( bool isLabel)?  updateIsLabel,}) {final _that = this;
switch (_that) {
case FetchFieldCreatorEvent() when fetch != null:
return fetch();case EditFieldCreatorEvent() when edit != null:
return edit(_that.field);case SelectFieldTypeEvent() when selectFieldType != null:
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
return updateTargetObject(_that.targetObject);case UpdateReferencePolicyEvent() when updateReferencePolicy != null:
return updateReferencePolicy(_that.policy);case FetchPicklistsEvent() when fetchPicklists != null:
return fetchPicklists();case UpdatePicklistEvent() when updatePicklist != null:
return updatePicklist(_that.picklist);case AddPicklistOptionEvent() when addPicklistOption != null:
return addPicklistOption(_that.option);case RemovePicklistOptionEvent() when removePicklistOption != null:
return removePicklistOption(_that.option);case UpdateDisplayFormatEvent() when updateDisplayFormat != null:
return updateDisplayFormat(_that.displayFormat);case UpdateCurrencyCodeEvent() when updateCurrencyCode != null:
return updateCurrencyCode(_that.currencyCode);case UpdatePrecisionEvent() when updatePrecision != null:
return updatePrecision(_that.precision);case UpdateScaleEvent() when updateScale != null:
return updateScale(_that.scale);case SearchPermissionSetsEvent() when searchPermissionSets != null:
return searchPermissionSets(_that.query);case ChangedSortOrderPermissionSetsEvent() when changedSortOrderPermissionSets != null:
return changedSortOrderPermissionSets(_that.sortOrder);case ToggleAllReadPermissionsEvent() when toggleAllReadPermissions != null:
return toggleAllReadPermissions(_that.value);case ToggleAllWritePermissionsEvent() when toggleAllWritePermissions != null:
return toggleAllWritePermissions(_that.value);case ShowOnlyPermissionWithReadAccessEvent() when showOnlyPermissionWithReadAccess != null:
return showOnlyPermissionWithReadAccess(_that.value);case ShowOnlyPermissionWithWriteAccessEvent() when showOnlyPermissionWithWriteAccess != null:
return showOnlyPermissionWithWriteAccess(_that.value);case RefreshFilteredPermissionsEvent() when refreshFilteredPermissions != null:
return refreshFilteredPermissions();case UpdateIsLabelEvent() when updateIsLabel != null:
return updateIsLabel(_that.isLabel);case _:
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


class EditFieldCreatorEvent implements FieldCreatorEvent {
  const EditFieldCreatorEvent({required this.field});
  

 final  FieldMetadata field;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditFieldCreatorEventCopyWith<EditFieldCreatorEvent> get copyWith => _$EditFieldCreatorEventCopyWithImpl<EditFieldCreatorEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditFieldCreatorEvent&&(identical(other.field, field) || other.field == field));
}


@override
int get hashCode => Object.hash(runtimeType,field);

@override
String toString() {
  return 'FieldCreatorEvent.edit(field: $field)';
}


}

/// @nodoc
abstract mixin class $EditFieldCreatorEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $EditFieldCreatorEventCopyWith(EditFieldCreatorEvent value, $Res Function(EditFieldCreatorEvent) _then) = _$EditFieldCreatorEventCopyWithImpl;
@useResult
$Res call({
 FieldMetadata field
});


$FieldMetadataCopyWith<$Res> get field;

}
/// @nodoc
class _$EditFieldCreatorEventCopyWithImpl<$Res>
    implements $EditFieldCreatorEventCopyWith<$Res> {
  _$EditFieldCreatorEventCopyWithImpl(this._self, this._then);

  final EditFieldCreatorEvent _self;
  final $Res Function(EditFieldCreatorEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field = null,}) {
  return _then(EditFieldCreatorEvent(
field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as FieldMetadata,
  ));
}

/// Create a copy of FieldCreatorEvent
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


class SelectFieldTypeEvent implements FieldCreatorEvent {
  const SelectFieldTypeEvent({required this.fieldType});
  

 final  FieldSubtype fieldType;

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
 FieldSubtype fieldType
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
as FieldSubtype,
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


class UpdateReferencePolicyEvent implements FieldCreatorEvent {
  const UpdateReferencePolicyEvent({required this.policy});
  

 final  ReferenceTypePolicy policy;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateReferencePolicyEventCopyWith<UpdateReferencePolicyEvent> get copyWith => _$UpdateReferencePolicyEventCopyWithImpl<UpdateReferencePolicyEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateReferencePolicyEvent&&(identical(other.policy, policy) || other.policy == policy));
}


@override
int get hashCode => Object.hash(runtimeType,policy);

@override
String toString() {
  return 'FieldCreatorEvent.updateReferencePolicy(policy: $policy)';
}


}

/// @nodoc
abstract mixin class $UpdateReferencePolicyEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $UpdateReferencePolicyEventCopyWith(UpdateReferencePolicyEvent value, $Res Function(UpdateReferencePolicyEvent) _then) = _$UpdateReferencePolicyEventCopyWithImpl;
@useResult
$Res call({
 ReferenceTypePolicy policy
});




}
/// @nodoc
class _$UpdateReferencePolicyEventCopyWithImpl<$Res>
    implements $UpdateReferencePolicyEventCopyWith<$Res> {
  _$UpdateReferencePolicyEventCopyWithImpl(this._self, this._then);

  final UpdateReferencePolicyEvent _self;
  final $Res Function(UpdateReferencePolicyEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? policy = null,}) {
  return _then(UpdateReferencePolicyEvent(
policy: null == policy ? _self.policy : policy // ignore: cast_nullable_to_non_nullable
as ReferenceTypePolicy,
  ));
}


}

/// @nodoc


class FetchPicklistsEvent implements FieldCreatorEvent {
  const FetchPicklistsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchPicklistsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FieldCreatorEvent.fetchPicklists()';
}


}




/// @nodoc


class UpdatePicklistEvent implements FieldCreatorEvent {
  const UpdatePicklistEvent({required this.picklist});
  

 final  Picklist? picklist;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdatePicklistEventCopyWith<UpdatePicklistEvent> get copyWith => _$UpdatePicklistEventCopyWithImpl<UpdatePicklistEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdatePicklistEvent&&(identical(other.picklist, picklist) || other.picklist == picklist));
}


@override
int get hashCode => Object.hash(runtimeType,picklist);

@override
String toString() {
  return 'FieldCreatorEvent.updatePicklist(picklist: $picklist)';
}


}

/// @nodoc
abstract mixin class $UpdatePicklistEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $UpdatePicklistEventCopyWith(UpdatePicklistEvent value, $Res Function(UpdatePicklistEvent) _then) = _$UpdatePicklistEventCopyWithImpl;
@useResult
$Res call({
 Picklist? picklist
});


$PicklistCopyWith<$Res>? get picklist;

}
/// @nodoc
class _$UpdatePicklistEventCopyWithImpl<$Res>
    implements $UpdatePicklistEventCopyWith<$Res> {
  _$UpdatePicklistEventCopyWithImpl(this._self, this._then);

  final UpdatePicklistEvent _self;
  final $Res Function(UpdatePicklistEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? picklist = freezed,}) {
  return _then(UpdatePicklistEvent(
picklist: freezed == picklist ? _self.picklist : picklist // ignore: cast_nullable_to_non_nullable
as Picklist?,
  ));
}

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PicklistCopyWith<$Res>? get picklist {
    if (_self.picklist == null) {
    return null;
  }

  return $PicklistCopyWith<$Res>(_self.picklist!, (value) {
    return _then(_self.copyWith(picklist: value));
  });
}
}

/// @nodoc


class AddPicklistOptionEvent implements FieldCreatorEvent {
  const AddPicklistOptionEvent({required this.option});
  

 final  String option;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddPicklistOptionEventCopyWith<AddPicklistOptionEvent> get copyWith => _$AddPicklistOptionEventCopyWithImpl<AddPicklistOptionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddPicklistOptionEvent&&(identical(other.option, option) || other.option == option));
}


@override
int get hashCode => Object.hash(runtimeType,option);

@override
String toString() {
  return 'FieldCreatorEvent.addPicklistOption(option: $option)';
}


}

/// @nodoc
abstract mixin class $AddPicklistOptionEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $AddPicklistOptionEventCopyWith(AddPicklistOptionEvent value, $Res Function(AddPicklistOptionEvent) _then) = _$AddPicklistOptionEventCopyWithImpl;
@useResult
$Res call({
 String option
});




}
/// @nodoc
class _$AddPicklistOptionEventCopyWithImpl<$Res>
    implements $AddPicklistOptionEventCopyWith<$Res> {
  _$AddPicklistOptionEventCopyWithImpl(this._self, this._then);

  final AddPicklistOptionEvent _self;
  final $Res Function(AddPicklistOptionEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? option = null,}) {
  return _then(AddPicklistOptionEvent(
option: null == option ? _self.option : option // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RemovePicklistOptionEvent implements FieldCreatorEvent {
  const RemovePicklistOptionEvent({required this.option});
  

 final  PicklistOption option;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemovePicklistOptionEventCopyWith<RemovePicklistOptionEvent> get copyWith => _$RemovePicklistOptionEventCopyWithImpl<RemovePicklistOptionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemovePicklistOptionEvent&&(identical(other.option, option) || other.option == option));
}


@override
int get hashCode => Object.hash(runtimeType,option);

@override
String toString() {
  return 'FieldCreatorEvent.removePicklistOption(option: $option)';
}


}

/// @nodoc
abstract mixin class $RemovePicklistOptionEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $RemovePicklistOptionEventCopyWith(RemovePicklistOptionEvent value, $Res Function(RemovePicklistOptionEvent) _then) = _$RemovePicklistOptionEventCopyWithImpl;
@useResult
$Res call({
 PicklistOption option
});


$PicklistOptionCopyWith<$Res> get option;

}
/// @nodoc
class _$RemovePicklistOptionEventCopyWithImpl<$Res>
    implements $RemovePicklistOptionEventCopyWith<$Res> {
  _$RemovePicklistOptionEventCopyWithImpl(this._self, this._then);

  final RemovePicklistOptionEvent _self;
  final $Res Function(RemovePicklistOptionEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? option = null,}) {
  return _then(RemovePicklistOptionEvent(
option: null == option ? _self.option : option // ignore: cast_nullable_to_non_nullable
as PicklistOption,
  ));
}

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PicklistOptionCopyWith<$Res> get option {
  
  return $PicklistOptionCopyWith<$Res>(_self.option, (value) {
    return _then(_self.copyWith(option: value));
  });
}
}

/// @nodoc


class UpdateDisplayFormatEvent implements FieldCreatorEvent {
  const UpdateDisplayFormatEvent({required this.displayFormat});
  

 final  DisplayFormat displayFormat;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateDisplayFormatEventCopyWith<UpdateDisplayFormatEvent> get copyWith => _$UpdateDisplayFormatEventCopyWithImpl<UpdateDisplayFormatEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateDisplayFormatEvent&&(identical(other.displayFormat, displayFormat) || other.displayFormat == displayFormat));
}


@override
int get hashCode => Object.hash(runtimeType,displayFormat);

@override
String toString() {
  return 'FieldCreatorEvent.updateDisplayFormat(displayFormat: $displayFormat)';
}


}

/// @nodoc
abstract mixin class $UpdateDisplayFormatEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $UpdateDisplayFormatEventCopyWith(UpdateDisplayFormatEvent value, $Res Function(UpdateDisplayFormatEvent) _then) = _$UpdateDisplayFormatEventCopyWithImpl;
@useResult
$Res call({
 DisplayFormat displayFormat
});


$DisplayFormatCopyWith<$Res> get displayFormat;

}
/// @nodoc
class _$UpdateDisplayFormatEventCopyWithImpl<$Res>
    implements $UpdateDisplayFormatEventCopyWith<$Res> {
  _$UpdateDisplayFormatEventCopyWithImpl(this._self, this._then);

  final UpdateDisplayFormatEvent _self;
  final $Res Function(UpdateDisplayFormatEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? displayFormat = null,}) {
  return _then(UpdateDisplayFormatEvent(
displayFormat: null == displayFormat ? _self.displayFormat : displayFormat // ignore: cast_nullable_to_non_nullable
as DisplayFormat,
  ));
}

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DisplayFormatCopyWith<$Res> get displayFormat {
  
  return $DisplayFormatCopyWith<$Res>(_self.displayFormat, (value) {
    return _then(_self.copyWith(displayFormat: value));
  });
}
}

/// @nodoc


class UpdateCurrencyCodeEvent implements FieldCreatorEvent {
  const UpdateCurrencyCodeEvent({required this.currencyCode});
  

 final  CurrencyCode currencyCode;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateCurrencyCodeEventCopyWith<UpdateCurrencyCodeEvent> get copyWith => _$UpdateCurrencyCodeEventCopyWithImpl<UpdateCurrencyCodeEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateCurrencyCodeEvent&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode));
}


@override
int get hashCode => Object.hash(runtimeType,currencyCode);

@override
String toString() {
  return 'FieldCreatorEvent.updateCurrencyCode(currencyCode: $currencyCode)';
}


}

/// @nodoc
abstract mixin class $UpdateCurrencyCodeEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $UpdateCurrencyCodeEventCopyWith(UpdateCurrencyCodeEvent value, $Res Function(UpdateCurrencyCodeEvent) _then) = _$UpdateCurrencyCodeEventCopyWithImpl;
@useResult
$Res call({
 CurrencyCode currencyCode
});




}
/// @nodoc
class _$UpdateCurrencyCodeEventCopyWithImpl<$Res>
    implements $UpdateCurrencyCodeEventCopyWith<$Res> {
  _$UpdateCurrencyCodeEventCopyWithImpl(this._self, this._then);

  final UpdateCurrencyCodeEvent _self;
  final $Res Function(UpdateCurrencyCodeEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? currencyCode = null,}) {
  return _then(UpdateCurrencyCodeEvent(
currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as CurrencyCode,
  ));
}


}

/// @nodoc


class UpdatePrecisionEvent implements FieldCreatorEvent {
  const UpdatePrecisionEvent({required this.precision});
  

 final  String precision;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdatePrecisionEventCopyWith<UpdatePrecisionEvent> get copyWith => _$UpdatePrecisionEventCopyWithImpl<UpdatePrecisionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdatePrecisionEvent&&(identical(other.precision, precision) || other.precision == precision));
}


@override
int get hashCode => Object.hash(runtimeType,precision);

@override
String toString() {
  return 'FieldCreatorEvent.updatePrecision(precision: $precision)';
}


}

/// @nodoc
abstract mixin class $UpdatePrecisionEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $UpdatePrecisionEventCopyWith(UpdatePrecisionEvent value, $Res Function(UpdatePrecisionEvent) _then) = _$UpdatePrecisionEventCopyWithImpl;
@useResult
$Res call({
 String precision
});




}
/// @nodoc
class _$UpdatePrecisionEventCopyWithImpl<$Res>
    implements $UpdatePrecisionEventCopyWith<$Res> {
  _$UpdatePrecisionEventCopyWithImpl(this._self, this._then);

  final UpdatePrecisionEvent _self;
  final $Res Function(UpdatePrecisionEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? precision = null,}) {
  return _then(UpdatePrecisionEvent(
precision: null == precision ? _self.precision : precision // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateScaleEvent implements FieldCreatorEvent {
  const UpdateScaleEvent({required this.scale});
  

 final  String scale;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateScaleEventCopyWith<UpdateScaleEvent> get copyWith => _$UpdateScaleEventCopyWithImpl<UpdateScaleEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateScaleEvent&&(identical(other.scale, scale) || other.scale == scale));
}


@override
int get hashCode => Object.hash(runtimeType,scale);

@override
String toString() {
  return 'FieldCreatorEvent.updateScale(scale: $scale)';
}


}

/// @nodoc
abstract mixin class $UpdateScaleEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $UpdateScaleEventCopyWith(UpdateScaleEvent value, $Res Function(UpdateScaleEvent) _then) = _$UpdateScaleEventCopyWithImpl;
@useResult
$Res call({
 String scale
});




}
/// @nodoc
class _$UpdateScaleEventCopyWithImpl<$Res>
    implements $UpdateScaleEventCopyWith<$Res> {
  _$UpdateScaleEventCopyWithImpl(this._self, this._then);

  final UpdateScaleEvent _self;
  final $Res Function(UpdateScaleEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? scale = null,}) {
  return _then(UpdateScaleEvent(
scale: null == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SearchPermissionSetsEvent implements FieldCreatorEvent {
  const SearchPermissionSetsEvent(this.query);
  

 final  String query;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchPermissionSetsEventCopyWith<SearchPermissionSetsEvent> get copyWith => _$SearchPermissionSetsEventCopyWithImpl<SearchPermissionSetsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchPermissionSetsEvent&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'FieldCreatorEvent.searchPermissionSets(query: $query)';
}


}

/// @nodoc
abstract mixin class $SearchPermissionSetsEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $SearchPermissionSetsEventCopyWith(SearchPermissionSetsEvent value, $Res Function(SearchPermissionSetsEvent) _then) = _$SearchPermissionSetsEventCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$SearchPermissionSetsEventCopyWithImpl<$Res>
    implements $SearchPermissionSetsEventCopyWith<$Res> {
  _$SearchPermissionSetsEventCopyWithImpl(this._self, this._then);

  final SearchPermissionSetsEvent _self;
  final $Res Function(SearchPermissionSetsEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(SearchPermissionSetsEvent(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ChangedSortOrderPermissionSetsEvent implements FieldCreatorEvent {
  const ChangedSortOrderPermissionSetsEvent(this.sortOrder);
  

 final  SortOrder sortOrder;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangedSortOrderPermissionSetsEventCopyWith<ChangedSortOrderPermissionSetsEvent> get copyWith => _$ChangedSortOrderPermissionSetsEventCopyWithImpl<ChangedSortOrderPermissionSetsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangedSortOrderPermissionSetsEvent&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}


@override
int get hashCode => Object.hash(runtimeType,sortOrder);

@override
String toString() {
  return 'FieldCreatorEvent.changedSortOrderPermissionSets(sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $ChangedSortOrderPermissionSetsEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $ChangedSortOrderPermissionSetsEventCopyWith(ChangedSortOrderPermissionSetsEvent value, $Res Function(ChangedSortOrderPermissionSetsEvent) _then) = _$ChangedSortOrderPermissionSetsEventCopyWithImpl;
@useResult
$Res call({
 SortOrder sortOrder
});




}
/// @nodoc
class _$ChangedSortOrderPermissionSetsEventCopyWithImpl<$Res>
    implements $ChangedSortOrderPermissionSetsEventCopyWith<$Res> {
  _$ChangedSortOrderPermissionSetsEventCopyWithImpl(this._self, this._then);

  final ChangedSortOrderPermissionSetsEvent _self;
  final $Res Function(ChangedSortOrderPermissionSetsEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sortOrder = null,}) {
  return _then(ChangedSortOrderPermissionSetsEvent(
null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as SortOrder,
  ));
}


}

/// @nodoc


class ToggleAllReadPermissionsEvent implements FieldCreatorEvent {
  const ToggleAllReadPermissionsEvent(this.value);
  

 final  bool value;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToggleAllReadPermissionsEventCopyWith<ToggleAllReadPermissionsEvent> get copyWith => _$ToggleAllReadPermissionsEventCopyWithImpl<ToggleAllReadPermissionsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleAllReadPermissionsEvent&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'FieldCreatorEvent.toggleAllReadPermissions(value: $value)';
}


}

/// @nodoc
abstract mixin class $ToggleAllReadPermissionsEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $ToggleAllReadPermissionsEventCopyWith(ToggleAllReadPermissionsEvent value, $Res Function(ToggleAllReadPermissionsEvent) _then) = _$ToggleAllReadPermissionsEventCopyWithImpl;
@useResult
$Res call({
 bool value
});




}
/// @nodoc
class _$ToggleAllReadPermissionsEventCopyWithImpl<$Res>
    implements $ToggleAllReadPermissionsEventCopyWith<$Res> {
  _$ToggleAllReadPermissionsEventCopyWithImpl(this._self, this._then);

  final ToggleAllReadPermissionsEvent _self;
  final $Res Function(ToggleAllReadPermissionsEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(ToggleAllReadPermissionsEvent(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ToggleAllWritePermissionsEvent implements FieldCreatorEvent {
  const ToggleAllWritePermissionsEvent(this.value);
  

 final  bool value;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToggleAllWritePermissionsEventCopyWith<ToggleAllWritePermissionsEvent> get copyWith => _$ToggleAllWritePermissionsEventCopyWithImpl<ToggleAllWritePermissionsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleAllWritePermissionsEvent&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'FieldCreatorEvent.toggleAllWritePermissions(value: $value)';
}


}

/// @nodoc
abstract mixin class $ToggleAllWritePermissionsEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $ToggleAllWritePermissionsEventCopyWith(ToggleAllWritePermissionsEvent value, $Res Function(ToggleAllWritePermissionsEvent) _then) = _$ToggleAllWritePermissionsEventCopyWithImpl;
@useResult
$Res call({
 bool value
});




}
/// @nodoc
class _$ToggleAllWritePermissionsEventCopyWithImpl<$Res>
    implements $ToggleAllWritePermissionsEventCopyWith<$Res> {
  _$ToggleAllWritePermissionsEventCopyWithImpl(this._self, this._then);

  final ToggleAllWritePermissionsEvent _self;
  final $Res Function(ToggleAllWritePermissionsEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(ToggleAllWritePermissionsEvent(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ShowOnlyPermissionWithReadAccessEvent implements FieldCreatorEvent {
  const ShowOnlyPermissionWithReadAccessEvent(this.value);
  

 final  bool? value;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShowOnlyPermissionWithReadAccessEventCopyWith<ShowOnlyPermissionWithReadAccessEvent> get copyWith => _$ShowOnlyPermissionWithReadAccessEventCopyWithImpl<ShowOnlyPermissionWithReadAccessEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShowOnlyPermissionWithReadAccessEvent&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'FieldCreatorEvent.showOnlyPermissionWithReadAccess(value: $value)';
}


}

/// @nodoc
abstract mixin class $ShowOnlyPermissionWithReadAccessEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $ShowOnlyPermissionWithReadAccessEventCopyWith(ShowOnlyPermissionWithReadAccessEvent value, $Res Function(ShowOnlyPermissionWithReadAccessEvent) _then) = _$ShowOnlyPermissionWithReadAccessEventCopyWithImpl;
@useResult
$Res call({
 bool? value
});




}
/// @nodoc
class _$ShowOnlyPermissionWithReadAccessEventCopyWithImpl<$Res>
    implements $ShowOnlyPermissionWithReadAccessEventCopyWith<$Res> {
  _$ShowOnlyPermissionWithReadAccessEventCopyWithImpl(this._self, this._then);

  final ShowOnlyPermissionWithReadAccessEvent _self;
  final $Res Function(ShowOnlyPermissionWithReadAccessEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = freezed,}) {
  return _then(ShowOnlyPermissionWithReadAccessEvent(
freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

/// @nodoc


class ShowOnlyPermissionWithWriteAccessEvent implements FieldCreatorEvent {
  const ShowOnlyPermissionWithWriteAccessEvent(this.value);
  

 final  bool? value;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShowOnlyPermissionWithWriteAccessEventCopyWith<ShowOnlyPermissionWithWriteAccessEvent> get copyWith => _$ShowOnlyPermissionWithWriteAccessEventCopyWithImpl<ShowOnlyPermissionWithWriteAccessEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShowOnlyPermissionWithWriteAccessEvent&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,value);

@override
String toString() {
  return 'FieldCreatorEvent.showOnlyPermissionWithWriteAccess(value: $value)';
}


}

/// @nodoc
abstract mixin class $ShowOnlyPermissionWithWriteAccessEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $ShowOnlyPermissionWithWriteAccessEventCopyWith(ShowOnlyPermissionWithWriteAccessEvent value, $Res Function(ShowOnlyPermissionWithWriteAccessEvent) _then) = _$ShowOnlyPermissionWithWriteAccessEventCopyWithImpl;
@useResult
$Res call({
 bool? value
});




}
/// @nodoc
class _$ShowOnlyPermissionWithWriteAccessEventCopyWithImpl<$Res>
    implements $ShowOnlyPermissionWithWriteAccessEventCopyWith<$Res> {
  _$ShowOnlyPermissionWithWriteAccessEventCopyWithImpl(this._self, this._then);

  final ShowOnlyPermissionWithWriteAccessEvent _self;
  final $Res Function(ShowOnlyPermissionWithWriteAccessEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = freezed,}) {
  return _then(ShowOnlyPermissionWithWriteAccessEvent(
freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

/// @nodoc


class RefreshFilteredPermissionsEvent implements FieldCreatorEvent {
  const RefreshFilteredPermissionsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshFilteredPermissionsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FieldCreatorEvent.refreshFilteredPermissions()';
}


}




/// @nodoc


class UpdateIsLabelEvent implements FieldCreatorEvent {
  const UpdateIsLabelEvent({required this.isLabel});
  

 final  bool isLabel;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateIsLabelEventCopyWith<UpdateIsLabelEvent> get copyWith => _$UpdateIsLabelEventCopyWithImpl<UpdateIsLabelEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateIsLabelEvent&&(identical(other.isLabel, isLabel) || other.isLabel == isLabel));
}


@override
int get hashCode => Object.hash(runtimeType,isLabel);

@override
String toString() {
  return 'FieldCreatorEvent.updateIsLabel(isLabel: $isLabel)';
}


}

/// @nodoc
abstract mixin class $UpdateIsLabelEventCopyWith<$Res> implements $FieldCreatorEventCopyWith<$Res> {
  factory $UpdateIsLabelEventCopyWith(UpdateIsLabelEvent value, $Res Function(UpdateIsLabelEvent) _then) = _$UpdateIsLabelEventCopyWithImpl;
@useResult
$Res call({
 bool isLabel
});




}
/// @nodoc
class _$UpdateIsLabelEventCopyWithImpl<$Res>
    implements $UpdateIsLabelEventCopyWith<$Res> {
  _$UpdateIsLabelEventCopyWithImpl(this._self, this._then);

  final UpdateIsLabelEvent _self;
  final $Res Function(UpdateIsLabelEvent) _then;

/// Create a copy of FieldCreatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isLabel = null,}) {
  return _then(UpdateIsLabelEvent(
isLabel: null == isLabel ? _self.isLabel : isLabel // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
