// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'field_creator_step.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FieldCreatorStep {

 FieldConfiguration? get fieldConfiguration;
/// Create a copy of FieldCreatorStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FieldCreatorStepCopyWith<FieldCreatorStep> get copyWith => _$FieldCreatorStepCopyWithImpl<FieldCreatorStep>(this as FieldCreatorStep, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FieldCreatorStep&&(identical(other.fieldConfiguration, fieldConfiguration) || other.fieldConfiguration == fieldConfiguration));
}


@override
int get hashCode => Object.hash(runtimeType,fieldConfiguration);

@override
String toString() {
  return 'FieldCreatorStep(fieldConfiguration: $fieldConfiguration)';
}


}

/// @nodoc
abstract mixin class $FieldCreatorStepCopyWith<$Res>  {
  factory $FieldCreatorStepCopyWith(FieldCreatorStep value, $Res Function(FieldCreatorStep) _then) = _$FieldCreatorStepCopyWithImpl;
@useResult
$Res call({
 FieldConfiguration fieldConfiguration
});


$FieldConfigurationCopyWith<$Res>? get fieldConfiguration;

}
/// @nodoc
class _$FieldCreatorStepCopyWithImpl<$Res>
    implements $FieldCreatorStepCopyWith<$Res> {
  _$FieldCreatorStepCopyWithImpl(this._self, this._then);

  final FieldCreatorStep _self;
  final $Res Function(FieldCreatorStep) _then;

/// Create a copy of FieldCreatorStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fieldConfiguration = null,}) {
  return _then(_self.copyWith(
fieldConfiguration: null == fieldConfiguration ? _self.fieldConfiguration! : fieldConfiguration // ignore: cast_nullable_to_non_nullable
as FieldConfiguration,
  ));
}
/// Create a copy of FieldCreatorStep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FieldConfigurationCopyWith<$Res>? get fieldConfiguration {
    if (_self.fieldConfiguration == null) {
    return null;
  }

  return $FieldConfigurationCopyWith<$Res>(_self.fieldConfiguration!, (value) {
    return _then(_self.copyWith(fieldConfiguration: value));
  });
}
}


/// Adds pattern-matching-related methods to [FieldCreatorStep].
extension FieldCreatorStepPatterns on FieldCreatorStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SelectField value)?  selectField,TResult Function( ConfigureSelectedField value)?  configureSelectedField,TResult Function( SetFieldLevelSecurity value)?  setFieldLevelSecurity,TResult Function( EditSelectedField value)?  editSelectedField,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SelectField() when selectField != null:
return selectField(_that);case ConfigureSelectedField() when configureSelectedField != null:
return configureSelectedField(_that);case SetFieldLevelSecurity() when setFieldLevelSecurity != null:
return setFieldLevelSecurity(_that);case EditSelectedField() when editSelectedField != null:
return editSelectedField(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SelectField value)  selectField,required TResult Function( ConfigureSelectedField value)  configureSelectedField,required TResult Function( SetFieldLevelSecurity value)  setFieldLevelSecurity,required TResult Function( EditSelectedField value)  editSelectedField,}){
final _that = this;
switch (_that) {
case SelectField():
return selectField(_that);case ConfigureSelectedField():
return configureSelectedField(_that);case SetFieldLevelSecurity():
return setFieldLevelSecurity(_that);case EditSelectedField():
return editSelectedField(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SelectField value)?  selectField,TResult? Function( ConfigureSelectedField value)?  configureSelectedField,TResult? Function( SetFieldLevelSecurity value)?  setFieldLevelSecurity,TResult? Function( EditSelectedField value)?  editSelectedField,}){
final _that = this;
switch (_that) {
case SelectField() when selectField != null:
return selectField(_that);case ConfigureSelectedField() when configureSelectedField != null:
return configureSelectedField(_that);case SetFieldLevelSecurity() when setFieldLevelSecurity != null:
return setFieldLevelSecurity(_that);case EditSelectedField() when editSelectedField != null:
return editSelectedField(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( FieldConfiguration? fieldConfiguration)?  selectField,TResult Function( FieldConfiguration fieldConfiguration)?  configureSelectedField,TResult Function( FieldConfiguration fieldConfiguration)?  setFieldLevelSecurity,TResult Function( FieldConfiguration fieldConfiguration,  FieldConfiguration originalFieldConfiguration)?  editSelectedField,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SelectField() when selectField != null:
return selectField(_that.fieldConfiguration);case ConfigureSelectedField() when configureSelectedField != null:
return configureSelectedField(_that.fieldConfiguration);case SetFieldLevelSecurity() when setFieldLevelSecurity != null:
return setFieldLevelSecurity(_that.fieldConfiguration);case EditSelectedField() when editSelectedField != null:
return editSelectedField(_that.fieldConfiguration,_that.originalFieldConfiguration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( FieldConfiguration? fieldConfiguration)  selectField,required TResult Function( FieldConfiguration fieldConfiguration)  configureSelectedField,required TResult Function( FieldConfiguration fieldConfiguration)  setFieldLevelSecurity,required TResult Function( FieldConfiguration fieldConfiguration,  FieldConfiguration originalFieldConfiguration)  editSelectedField,}) {final _that = this;
switch (_that) {
case SelectField():
return selectField(_that.fieldConfiguration);case ConfigureSelectedField():
return configureSelectedField(_that.fieldConfiguration);case SetFieldLevelSecurity():
return setFieldLevelSecurity(_that.fieldConfiguration);case EditSelectedField():
return editSelectedField(_that.fieldConfiguration,_that.originalFieldConfiguration);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( FieldConfiguration? fieldConfiguration)?  selectField,TResult? Function( FieldConfiguration fieldConfiguration)?  configureSelectedField,TResult? Function( FieldConfiguration fieldConfiguration)?  setFieldLevelSecurity,TResult? Function( FieldConfiguration fieldConfiguration,  FieldConfiguration originalFieldConfiguration)?  editSelectedField,}) {final _that = this;
switch (_that) {
case SelectField() when selectField != null:
return selectField(_that.fieldConfiguration);case ConfigureSelectedField() when configureSelectedField != null:
return configureSelectedField(_that.fieldConfiguration);case SetFieldLevelSecurity() when setFieldLevelSecurity != null:
return setFieldLevelSecurity(_that.fieldConfiguration);case EditSelectedField() when editSelectedField != null:
return editSelectedField(_that.fieldConfiguration,_that.originalFieldConfiguration);case _:
  return null;

}
}

}

/// @nodoc


class SelectField extends FieldCreatorStep {
  const SelectField({this.fieldConfiguration}): super._();
  

@override final  FieldConfiguration? fieldConfiguration;

/// Create a copy of FieldCreatorStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectFieldCopyWith<SelectField> get copyWith => _$SelectFieldCopyWithImpl<SelectField>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectField&&(identical(other.fieldConfiguration, fieldConfiguration) || other.fieldConfiguration == fieldConfiguration));
}


@override
int get hashCode => Object.hash(runtimeType,fieldConfiguration);

@override
String toString() {
  return 'FieldCreatorStep.selectField(fieldConfiguration: $fieldConfiguration)';
}


}

/// @nodoc
abstract mixin class $SelectFieldCopyWith<$Res> implements $FieldCreatorStepCopyWith<$Res> {
  factory $SelectFieldCopyWith(SelectField value, $Res Function(SelectField) _then) = _$SelectFieldCopyWithImpl;
@override @useResult
$Res call({
 FieldConfiguration? fieldConfiguration
});


@override $FieldConfigurationCopyWith<$Res>? get fieldConfiguration;

}
/// @nodoc
class _$SelectFieldCopyWithImpl<$Res>
    implements $SelectFieldCopyWith<$Res> {
  _$SelectFieldCopyWithImpl(this._self, this._then);

  final SelectField _self;
  final $Res Function(SelectField) _then;

/// Create a copy of FieldCreatorStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fieldConfiguration = freezed,}) {
  return _then(SelectField(
fieldConfiguration: freezed == fieldConfiguration ? _self.fieldConfiguration : fieldConfiguration // ignore: cast_nullable_to_non_nullable
as FieldConfiguration?,
  ));
}

/// Create a copy of FieldCreatorStep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FieldConfigurationCopyWith<$Res>? get fieldConfiguration {
    if (_self.fieldConfiguration == null) {
    return null;
  }

  return $FieldConfigurationCopyWith<$Res>(_self.fieldConfiguration!, (value) {
    return _then(_self.copyWith(fieldConfiguration: value));
  });
}
}

/// @nodoc


class ConfigureSelectedField extends FieldCreatorStep {
  const ConfigureSelectedField({required this.fieldConfiguration}): super._();
  

@override final  FieldConfiguration fieldConfiguration;

/// Create a copy of FieldCreatorStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigureSelectedFieldCopyWith<ConfigureSelectedField> get copyWith => _$ConfigureSelectedFieldCopyWithImpl<ConfigureSelectedField>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigureSelectedField&&(identical(other.fieldConfiguration, fieldConfiguration) || other.fieldConfiguration == fieldConfiguration));
}


@override
int get hashCode => Object.hash(runtimeType,fieldConfiguration);

@override
String toString() {
  return 'FieldCreatorStep.configureSelectedField(fieldConfiguration: $fieldConfiguration)';
}


}

/// @nodoc
abstract mixin class $ConfigureSelectedFieldCopyWith<$Res> implements $FieldCreatorStepCopyWith<$Res> {
  factory $ConfigureSelectedFieldCopyWith(ConfigureSelectedField value, $Res Function(ConfigureSelectedField) _then) = _$ConfigureSelectedFieldCopyWithImpl;
@override @useResult
$Res call({
 FieldConfiguration fieldConfiguration
});


@override $FieldConfigurationCopyWith<$Res> get fieldConfiguration;

}
/// @nodoc
class _$ConfigureSelectedFieldCopyWithImpl<$Res>
    implements $ConfigureSelectedFieldCopyWith<$Res> {
  _$ConfigureSelectedFieldCopyWithImpl(this._self, this._then);

  final ConfigureSelectedField _self;
  final $Res Function(ConfigureSelectedField) _then;

/// Create a copy of FieldCreatorStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fieldConfiguration = null,}) {
  return _then(ConfigureSelectedField(
fieldConfiguration: null == fieldConfiguration ? _self.fieldConfiguration : fieldConfiguration // ignore: cast_nullable_to_non_nullable
as FieldConfiguration,
  ));
}

/// Create a copy of FieldCreatorStep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FieldConfigurationCopyWith<$Res> get fieldConfiguration {
  
  return $FieldConfigurationCopyWith<$Res>(_self.fieldConfiguration, (value) {
    return _then(_self.copyWith(fieldConfiguration: value));
  });
}
}

/// @nodoc


class SetFieldLevelSecurity extends FieldCreatorStep {
  const SetFieldLevelSecurity({required this.fieldConfiguration}): super._();
  

@override final  FieldConfiguration fieldConfiguration;

/// Create a copy of FieldCreatorStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetFieldLevelSecurityCopyWith<SetFieldLevelSecurity> get copyWith => _$SetFieldLevelSecurityCopyWithImpl<SetFieldLevelSecurity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetFieldLevelSecurity&&(identical(other.fieldConfiguration, fieldConfiguration) || other.fieldConfiguration == fieldConfiguration));
}


@override
int get hashCode => Object.hash(runtimeType,fieldConfiguration);

@override
String toString() {
  return 'FieldCreatorStep.setFieldLevelSecurity(fieldConfiguration: $fieldConfiguration)';
}


}

/// @nodoc
abstract mixin class $SetFieldLevelSecurityCopyWith<$Res> implements $FieldCreatorStepCopyWith<$Res> {
  factory $SetFieldLevelSecurityCopyWith(SetFieldLevelSecurity value, $Res Function(SetFieldLevelSecurity) _then) = _$SetFieldLevelSecurityCopyWithImpl;
@override @useResult
$Res call({
 FieldConfiguration fieldConfiguration
});


@override $FieldConfigurationCopyWith<$Res> get fieldConfiguration;

}
/// @nodoc
class _$SetFieldLevelSecurityCopyWithImpl<$Res>
    implements $SetFieldLevelSecurityCopyWith<$Res> {
  _$SetFieldLevelSecurityCopyWithImpl(this._self, this._then);

  final SetFieldLevelSecurity _self;
  final $Res Function(SetFieldLevelSecurity) _then;

/// Create a copy of FieldCreatorStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fieldConfiguration = null,}) {
  return _then(SetFieldLevelSecurity(
fieldConfiguration: null == fieldConfiguration ? _self.fieldConfiguration : fieldConfiguration // ignore: cast_nullable_to_non_nullable
as FieldConfiguration,
  ));
}

/// Create a copy of FieldCreatorStep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FieldConfigurationCopyWith<$Res> get fieldConfiguration {
  
  return $FieldConfigurationCopyWith<$Res>(_self.fieldConfiguration, (value) {
    return _then(_self.copyWith(fieldConfiguration: value));
  });
}
}

/// @nodoc


class EditSelectedField extends FieldCreatorStep {
  const EditSelectedField({required this.fieldConfiguration, required this.originalFieldConfiguration}): super._();
  

@override final  FieldConfiguration fieldConfiguration;
 final  FieldConfiguration originalFieldConfiguration;

/// Create a copy of FieldCreatorStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditSelectedFieldCopyWith<EditSelectedField> get copyWith => _$EditSelectedFieldCopyWithImpl<EditSelectedField>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditSelectedField&&(identical(other.fieldConfiguration, fieldConfiguration) || other.fieldConfiguration == fieldConfiguration)&&(identical(other.originalFieldConfiguration, originalFieldConfiguration) || other.originalFieldConfiguration == originalFieldConfiguration));
}


@override
int get hashCode => Object.hash(runtimeType,fieldConfiguration,originalFieldConfiguration);

@override
String toString() {
  return 'FieldCreatorStep.editSelectedField(fieldConfiguration: $fieldConfiguration, originalFieldConfiguration: $originalFieldConfiguration)';
}


}

/// @nodoc
abstract mixin class $EditSelectedFieldCopyWith<$Res> implements $FieldCreatorStepCopyWith<$Res> {
  factory $EditSelectedFieldCopyWith(EditSelectedField value, $Res Function(EditSelectedField) _then) = _$EditSelectedFieldCopyWithImpl;
@override @useResult
$Res call({
 FieldConfiguration fieldConfiguration, FieldConfiguration originalFieldConfiguration
});


@override $FieldConfigurationCopyWith<$Res> get fieldConfiguration;$FieldConfigurationCopyWith<$Res> get originalFieldConfiguration;

}
/// @nodoc
class _$EditSelectedFieldCopyWithImpl<$Res>
    implements $EditSelectedFieldCopyWith<$Res> {
  _$EditSelectedFieldCopyWithImpl(this._self, this._then);

  final EditSelectedField _self;
  final $Res Function(EditSelectedField) _then;

/// Create a copy of FieldCreatorStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fieldConfiguration = null,Object? originalFieldConfiguration = null,}) {
  return _then(EditSelectedField(
fieldConfiguration: null == fieldConfiguration ? _self.fieldConfiguration : fieldConfiguration // ignore: cast_nullable_to_non_nullable
as FieldConfiguration,originalFieldConfiguration: null == originalFieldConfiguration ? _self.originalFieldConfiguration : originalFieldConfiguration // ignore: cast_nullable_to_non_nullable
as FieldConfiguration,
  ));
}

/// Create a copy of FieldCreatorStep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FieldConfigurationCopyWith<$Res> get fieldConfiguration {
  
  return $FieldConfigurationCopyWith<$Res>(_self.fieldConfiguration, (value) {
    return _then(_self.copyWith(fieldConfiguration: value));
  });
}/// Create a copy of FieldCreatorStep
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FieldConfigurationCopyWith<$Res> get originalFieldConfiguration {
  
  return $FieldConfigurationCopyWith<$Res>(_self.originalFieldConfiguration, (value) {
    return _then(_self.copyWith(originalFieldConfiguration: value));
  });
}
}

// dart format on
