// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'field_metadata.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FieldMetadata {

 String get label; String get apiName; String get type; FieldSubtype? get subtype; String get description; bool get required; Map<String, dynamic> get config; List<FieldPermission> get permissions;
/// Create a copy of FieldMetadata
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FieldMetadataCopyWith<FieldMetadata> get copyWith => _$FieldMetadataCopyWithImpl<FieldMetadata>(this as FieldMetadata, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FieldMetadata&&(identical(other.label, label) || other.label == label)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&const DeepCollectionEquality().equals(other.config, config)&&const DeepCollectionEquality().equals(other.permissions, permissions));
}


@override
int get hashCode => Object.hash(runtimeType,label,apiName,type,subtype,description,required,const DeepCollectionEquality().hash(config),const DeepCollectionEquality().hash(permissions));

@override
String toString() {
  return 'FieldMetadata(label: $label, apiName: $apiName, type: $type, subtype: $subtype, description: $description, required: $required, config: $config, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class $FieldMetadataCopyWith<$Res>  {
  factory $FieldMetadataCopyWith(FieldMetadata value, $Res Function(FieldMetadata) _then) = _$FieldMetadataCopyWithImpl;
@useResult
$Res call({
 String label, String apiName, String type, FieldSubtype? subtype, String description, bool required, Map<String, dynamic> config, List<FieldPermission> permissions
});




}
/// @nodoc
class _$FieldMetadataCopyWithImpl<$Res>
    implements $FieldMetadataCopyWith<$Res> {
  _$FieldMetadataCopyWithImpl(this._self, this._then);

  final FieldMetadata _self;
  final $Res Function(FieldMetadata) _then;

/// Create a copy of FieldMetadata
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? apiName = null,Object? type = null,Object? subtype = freezed,Object? description = null,Object? required = null,Object? config = null,Object? permissions = null,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: freezed == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<FieldPermission>,
  ));
}

}


/// Adds pattern-matching-related methods to [FieldMetadata].
extension FieldMetadataPatterns on FieldMetadata {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FieldMetadata value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FieldMetadata() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FieldMetadata value)  $default,){
final _that = this;
switch (_that) {
case _FieldMetadata():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FieldMetadata value)?  $default,){
final _that = this;
switch (_that) {
case _FieldMetadata() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String apiName,  String type,  FieldSubtype? subtype,  String description,  bool required,  Map<String, dynamic> config,  List<FieldPermission> permissions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FieldMetadata() when $default != null:
return $default(_that.label,_that.apiName,_that.type,_that.subtype,_that.description,_that.required,_that.config,_that.permissions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String apiName,  String type,  FieldSubtype? subtype,  String description,  bool required,  Map<String, dynamic> config,  List<FieldPermission> permissions)  $default,) {final _that = this;
switch (_that) {
case _FieldMetadata():
return $default(_that.label,_that.apiName,_that.type,_that.subtype,_that.description,_that.required,_that.config,_that.permissions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String apiName,  String type,  FieldSubtype? subtype,  String description,  bool required,  Map<String, dynamic> config,  List<FieldPermission> permissions)?  $default,) {final _that = this;
switch (_that) {
case _FieldMetadata() when $default != null:
return $default(_that.label,_that.apiName,_that.type,_that.subtype,_that.description,_that.required,_that.config,_that.permissions);case _:
  return null;

}
}

}

/// @nodoc


class _FieldMetadata implements FieldMetadata {
  const _FieldMetadata({required this.label, required this.apiName, required this.type, required this.subtype, required this.description, required this.required, required final  Map<String, dynamic> config, required final  List<FieldPermission> permissions}): _config = config,_permissions = permissions;
  

@override final  String label;
@override final  String apiName;
@override final  String type;
@override final  FieldSubtype? subtype;
@override final  String description;
@override final  bool required;
 final  Map<String, dynamic> _config;
@override Map<String, dynamic> get config {
  if (_config is EqualUnmodifiableMapView) return _config;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_config);
}

 final  List<FieldPermission> _permissions;
@override List<FieldPermission> get permissions {
  if (_permissions is EqualUnmodifiableListView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_permissions);
}


/// Create a copy of FieldMetadata
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FieldMetadataCopyWith<_FieldMetadata> get copyWith => __$FieldMetadataCopyWithImpl<_FieldMetadata>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FieldMetadata&&(identical(other.label, label) || other.label == label)&&(identical(other.apiName, apiName) || other.apiName == apiName)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtype, subtype) || other.subtype == subtype)&&(identical(other.description, description) || other.description == description)&&(identical(other.required, required) || other.required == required)&&const DeepCollectionEquality().equals(other._config, _config)&&const DeepCollectionEquality().equals(other._permissions, _permissions));
}


@override
int get hashCode => Object.hash(runtimeType,label,apiName,type,subtype,description,required,const DeepCollectionEquality().hash(_config),const DeepCollectionEquality().hash(_permissions));

@override
String toString() {
  return 'FieldMetadata(label: $label, apiName: $apiName, type: $type, subtype: $subtype, description: $description, required: $required, config: $config, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class _$FieldMetadataCopyWith<$Res> implements $FieldMetadataCopyWith<$Res> {
  factory _$FieldMetadataCopyWith(_FieldMetadata value, $Res Function(_FieldMetadata) _then) = __$FieldMetadataCopyWithImpl;
@override @useResult
$Res call({
 String label, String apiName, String type, FieldSubtype? subtype, String description, bool required, Map<String, dynamic> config, List<FieldPermission> permissions
});




}
/// @nodoc
class __$FieldMetadataCopyWithImpl<$Res>
    implements _$FieldMetadataCopyWith<$Res> {
  __$FieldMetadataCopyWithImpl(this._self, this._then);

  final _FieldMetadata _self;
  final $Res Function(_FieldMetadata) _then;

/// Create a copy of FieldMetadata
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? apiName = null,Object? type = null,Object? subtype = freezed,Object? description = null,Object? required = null,Object? config = null,Object? permissions = null,}) {
  return _then(_FieldMetadata(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,apiName: null == apiName ? _self.apiName : apiName // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,subtype: freezed == subtype ? _self.subtype : subtype // ignore: cast_nullable_to_non_nullable
as FieldSubtype?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,required: null == required ? _self.required : required // ignore: cast_nullable_to_non_nullable
as bool,config: null == config ? _self._config : config // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<FieldPermission>,
  ));
}


}

// dart format on
