// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'modification_decorator.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ModificationDecorator<T,K,R> {

 T get value; Map<K, R>? get validationErrors;
/// Create a copy of ModificationDecorator
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModificationDecoratorCopyWith<T, K, R, ModificationDecorator<T, K, R>> get copyWith => _$ModificationDecoratorCopyWithImpl<T, K, R, ModificationDecorator<T, K, R>>(this as ModificationDecorator<T, K, R>, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModificationDecorator<T, K, R>&&const DeepCollectionEquality().equals(other.value, value)&&const DeepCollectionEquality().equals(other.validationErrors, validationErrors));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(value),const DeepCollectionEquality().hash(validationErrors));

@override
String toString() {
  return 'ModificationDecorator<$T, $K, $R>(value: $value, validationErrors: $validationErrors)';
}


}

/// @nodoc
abstract mixin class $ModificationDecoratorCopyWith<T,K,R,$Res>  {
  factory $ModificationDecoratorCopyWith(ModificationDecorator<T, K, R> value, $Res Function(ModificationDecorator<T, K, R>) _then) = _$ModificationDecoratorCopyWithImpl;
@useResult
$Res call({
 T value, Map<K, R>? validationErrors
});




}
/// @nodoc
class _$ModificationDecoratorCopyWithImpl<T,K,R,$Res>
    implements $ModificationDecoratorCopyWith<T, K, R, $Res> {
  _$ModificationDecoratorCopyWithImpl(this._self, this._then);

  final ModificationDecorator<T, K, R> _self;
  final $Res Function(ModificationDecorator<T, K, R>) _then;

/// Create a copy of ModificationDecorator
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = freezed,Object? validationErrors = freezed,}) {
  return _then(_self.copyWith(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,validationErrors: freezed == validationErrors ? _self.validationErrors : validationErrors // ignore: cast_nullable_to_non_nullable
as Map<K, R>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ModificationDecorator].
extension ModificationDecoratorPatterns<T,K,R> on ModificationDecorator<T, K, R> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ModificationDecoratorCreating<T, K, R> value)?  creating,TResult Function( ModificationDecoratorNotEdited<T, K, R> value)?  notEdited,TResult Function( ModificationDecoratorEdited<T, K, R> value)?  edited,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ModificationDecoratorCreating() when creating != null:
return creating(_that);case ModificationDecoratorNotEdited() when notEdited != null:
return notEdited(_that);case ModificationDecoratorEdited() when edited != null:
return edited(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ModificationDecoratorCreating<T, K, R> value)  creating,required TResult Function( ModificationDecoratorNotEdited<T, K, R> value)  notEdited,required TResult Function( ModificationDecoratorEdited<T, K, R> value)  edited,}){
final _that = this;
switch (_that) {
case ModificationDecoratorCreating():
return creating(_that);case ModificationDecoratorNotEdited():
return notEdited(_that);case ModificationDecoratorEdited():
return edited(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ModificationDecoratorCreating<T, K, R> value)?  creating,TResult? Function( ModificationDecoratorNotEdited<T, K, R> value)?  notEdited,TResult? Function( ModificationDecoratorEdited<T, K, R> value)?  edited,}){
final _that = this;
switch (_that) {
case ModificationDecoratorCreating() when creating != null:
return creating(_that);case ModificationDecoratorNotEdited() when notEdited != null:
return notEdited(_that);case ModificationDecoratorEdited() when edited != null:
return edited(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( T value,  Map<K, R>? validationErrors)?  creating,TResult Function( T value,  Map<K, R>? validationErrors)?  notEdited,TResult Function( T value,  T modifiedValue,  Map<K, R>? validationErrors)?  edited,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ModificationDecoratorCreating() when creating != null:
return creating(_that.value,_that.validationErrors);case ModificationDecoratorNotEdited() when notEdited != null:
return notEdited(_that.value,_that.validationErrors);case ModificationDecoratorEdited() when edited != null:
return edited(_that.value,_that.modifiedValue,_that.validationErrors);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( T value,  Map<K, R>? validationErrors)  creating,required TResult Function( T value,  Map<K, R>? validationErrors)  notEdited,required TResult Function( T value,  T modifiedValue,  Map<K, R>? validationErrors)  edited,}) {final _that = this;
switch (_that) {
case ModificationDecoratorCreating():
return creating(_that.value,_that.validationErrors);case ModificationDecoratorNotEdited():
return notEdited(_that.value,_that.validationErrors);case ModificationDecoratorEdited():
return edited(_that.value,_that.modifiedValue,_that.validationErrors);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( T value,  Map<K, R>? validationErrors)?  creating,TResult? Function( T value,  Map<K, R>? validationErrors)?  notEdited,TResult? Function( T value,  T modifiedValue,  Map<K, R>? validationErrors)?  edited,}) {final _that = this;
switch (_that) {
case ModificationDecoratorCreating() when creating != null:
return creating(_that.value,_that.validationErrors);case ModificationDecoratorNotEdited() when notEdited != null:
return notEdited(_that.value,_that.validationErrors);case ModificationDecoratorEdited() when edited != null:
return edited(_that.value,_that.modifiedValue,_that.validationErrors);case _:
  return null;

}
}

}

/// @nodoc


class ModificationDecoratorCreating<T,K,R> extends ModificationDecorator<T, K, R> {
  const ModificationDecoratorCreating({required this.value, final  Map<K, R>? validationErrors}): _validationErrors = validationErrors,super._();
  

@override final  T value;
 final  Map<K, R>? _validationErrors;
@override Map<K, R>? get validationErrors {
  final value = _validationErrors;
  if (value == null) return null;
  if (_validationErrors is EqualUnmodifiableMapView) return _validationErrors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of ModificationDecorator
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModificationDecoratorCreatingCopyWith<T, K, R, ModificationDecoratorCreating<T, K, R>> get copyWith => _$ModificationDecoratorCreatingCopyWithImpl<T, K, R, ModificationDecoratorCreating<T, K, R>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModificationDecoratorCreating<T, K, R>&&const DeepCollectionEquality().equals(other.value, value)&&const DeepCollectionEquality().equals(other._validationErrors, _validationErrors));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(value),const DeepCollectionEquality().hash(_validationErrors));

@override
String toString() {
  return 'ModificationDecorator<$T, $K, $R>.creating(value: $value, validationErrors: $validationErrors)';
}


}

/// @nodoc
abstract mixin class $ModificationDecoratorCreatingCopyWith<T,K,R,$Res> implements $ModificationDecoratorCopyWith<T, K, R, $Res> {
  factory $ModificationDecoratorCreatingCopyWith(ModificationDecoratorCreating<T, K, R> value, $Res Function(ModificationDecoratorCreating<T, K, R>) _then) = _$ModificationDecoratorCreatingCopyWithImpl;
@override @useResult
$Res call({
 T value, Map<K, R>? validationErrors
});




}
/// @nodoc
class _$ModificationDecoratorCreatingCopyWithImpl<T,K,R,$Res>
    implements $ModificationDecoratorCreatingCopyWith<T, K, R, $Res> {
  _$ModificationDecoratorCreatingCopyWithImpl(this._self, this._then);

  final ModificationDecoratorCreating<T, K, R> _self;
  final $Res Function(ModificationDecoratorCreating<T, K, R>) _then;

/// Create a copy of ModificationDecorator
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,Object? validationErrors = freezed,}) {
  return _then(ModificationDecoratorCreating<T, K, R>(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,validationErrors: freezed == validationErrors ? _self._validationErrors : validationErrors // ignore: cast_nullable_to_non_nullable
as Map<K, R>?,
  ));
}


}

/// @nodoc


class ModificationDecoratorNotEdited<T,K,R> extends ModificationDecorator<T, K, R> {
  const ModificationDecoratorNotEdited({required this.value, final  Map<K, R>? validationErrors}): _validationErrors = validationErrors,super._();
  

@override final  T value;
 final  Map<K, R>? _validationErrors;
@override Map<K, R>? get validationErrors {
  final value = _validationErrors;
  if (value == null) return null;
  if (_validationErrors is EqualUnmodifiableMapView) return _validationErrors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of ModificationDecorator
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModificationDecoratorNotEditedCopyWith<T, K, R, ModificationDecoratorNotEdited<T, K, R>> get copyWith => _$ModificationDecoratorNotEditedCopyWithImpl<T, K, R, ModificationDecoratorNotEdited<T, K, R>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModificationDecoratorNotEdited<T, K, R>&&const DeepCollectionEquality().equals(other.value, value)&&const DeepCollectionEquality().equals(other._validationErrors, _validationErrors));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(value),const DeepCollectionEquality().hash(_validationErrors));

@override
String toString() {
  return 'ModificationDecorator<$T, $K, $R>.notEdited(value: $value, validationErrors: $validationErrors)';
}


}

/// @nodoc
abstract mixin class $ModificationDecoratorNotEditedCopyWith<T,K,R,$Res> implements $ModificationDecoratorCopyWith<T, K, R, $Res> {
  factory $ModificationDecoratorNotEditedCopyWith(ModificationDecoratorNotEdited<T, K, R> value, $Res Function(ModificationDecoratorNotEdited<T, K, R>) _then) = _$ModificationDecoratorNotEditedCopyWithImpl;
@override @useResult
$Res call({
 T value, Map<K, R>? validationErrors
});




}
/// @nodoc
class _$ModificationDecoratorNotEditedCopyWithImpl<T,K,R,$Res>
    implements $ModificationDecoratorNotEditedCopyWith<T, K, R, $Res> {
  _$ModificationDecoratorNotEditedCopyWithImpl(this._self, this._then);

  final ModificationDecoratorNotEdited<T, K, R> _self;
  final $Res Function(ModificationDecoratorNotEdited<T, K, R>) _then;

/// Create a copy of ModificationDecorator
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,Object? validationErrors = freezed,}) {
  return _then(ModificationDecoratorNotEdited<T, K, R>(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,validationErrors: freezed == validationErrors ? _self._validationErrors : validationErrors // ignore: cast_nullable_to_non_nullable
as Map<K, R>?,
  ));
}


}

/// @nodoc


class ModificationDecoratorEdited<T,K,R> extends ModificationDecorator<T, K, R> {
  const ModificationDecoratorEdited({required this.value, required this.modifiedValue, final  Map<K, R>? validationErrors}): _validationErrors = validationErrors,super._();
  

@override final  T value;
 final  T modifiedValue;
 final  Map<K, R>? _validationErrors;
@override Map<K, R>? get validationErrors {
  final value = _validationErrors;
  if (value == null) return null;
  if (_validationErrors is EqualUnmodifiableMapView) return _validationErrors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of ModificationDecorator
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModificationDecoratorEditedCopyWith<T, K, R, ModificationDecoratorEdited<T, K, R>> get copyWith => _$ModificationDecoratorEditedCopyWithImpl<T, K, R, ModificationDecoratorEdited<T, K, R>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModificationDecoratorEdited<T, K, R>&&const DeepCollectionEquality().equals(other.value, value)&&const DeepCollectionEquality().equals(other.modifiedValue, modifiedValue)&&const DeepCollectionEquality().equals(other._validationErrors, _validationErrors));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(value),const DeepCollectionEquality().hash(modifiedValue),const DeepCollectionEquality().hash(_validationErrors));

@override
String toString() {
  return 'ModificationDecorator<$T, $K, $R>.edited(value: $value, modifiedValue: $modifiedValue, validationErrors: $validationErrors)';
}


}

/// @nodoc
abstract mixin class $ModificationDecoratorEditedCopyWith<T,K,R,$Res> implements $ModificationDecoratorCopyWith<T, K, R, $Res> {
  factory $ModificationDecoratorEditedCopyWith(ModificationDecoratorEdited<T, K, R> value, $Res Function(ModificationDecoratorEdited<T, K, R>) _then) = _$ModificationDecoratorEditedCopyWithImpl;
@override @useResult
$Res call({
 T value, T modifiedValue, Map<K, R>? validationErrors
});




}
/// @nodoc
class _$ModificationDecoratorEditedCopyWithImpl<T,K,R,$Res>
    implements $ModificationDecoratorEditedCopyWith<T, K, R, $Res> {
  _$ModificationDecoratorEditedCopyWithImpl(this._self, this._then);

  final ModificationDecoratorEdited<T, K, R> _self;
  final $Res Function(ModificationDecoratorEdited<T, K, R>) _then;

/// Create a copy of ModificationDecorator
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,Object? modifiedValue = freezed,Object? validationErrors = freezed,}) {
  return _then(ModificationDecoratorEdited<T, K, R>(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,modifiedValue: freezed == modifiedValue ? _self.modifiedValue : modifiedValue // ignore: cast_nullable_to_non_nullable
as T,validationErrors: freezed == validationErrors ? _self._validationErrors : validationErrors // ignore: cast_nullable_to_non_nullable
as Map<K, R>?,
  ));
}


}

// dart format on
