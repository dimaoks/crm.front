// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'territory_model_creator_effect.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TerritoryModelCreatorEffect {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TerritoryModelCreatorEffect);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TerritoryModelCreatorEffect()';
}


}

/// @nodoc
class $TerritoryModelCreatorEffectCopyWith<$Res>  {
$TerritoryModelCreatorEffectCopyWith(TerritoryModelCreatorEffect _, $Res Function(TerritoryModelCreatorEffect) __);
}


/// Adds pattern-matching-related methods to [TerritoryModelCreatorEffect].
extension TerritoryModelCreatorEffectPatterns on TerritoryModelCreatorEffect {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ModelCreatedEffect value)?  modelCreated,TResult Function( ModelUpdatedEffect value)?  modelUpdated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ModelCreatedEffect() when modelCreated != null:
return modelCreated(_that);case ModelUpdatedEffect() when modelUpdated != null:
return modelUpdated(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ModelCreatedEffect value)  modelCreated,required TResult Function( ModelUpdatedEffect value)  modelUpdated,}){
final _that = this;
switch (_that) {
case ModelCreatedEffect():
return modelCreated(_that);case ModelUpdatedEffect():
return modelUpdated(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ModelCreatedEffect value)?  modelCreated,TResult? Function( ModelUpdatedEffect value)?  modelUpdated,}){
final _that = this;
switch (_that) {
case ModelCreatedEffect() when modelCreated != null:
return modelCreated(_that);case ModelUpdatedEffect() when modelUpdated != null:
return modelUpdated(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  modelCreated,TResult Function()?  modelUpdated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ModelCreatedEffect() when modelCreated != null:
return modelCreated();case ModelUpdatedEffect() when modelUpdated != null:
return modelUpdated();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  modelCreated,required TResult Function()  modelUpdated,}) {final _that = this;
switch (_that) {
case ModelCreatedEffect():
return modelCreated();case ModelUpdatedEffect():
return modelUpdated();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  modelCreated,TResult? Function()?  modelUpdated,}) {final _that = this;
switch (_that) {
case ModelCreatedEffect() when modelCreated != null:
return modelCreated();case ModelUpdatedEffect() when modelUpdated != null:
return modelUpdated();case _:
  return null;

}
}

}

/// @nodoc


class ModelCreatedEffect implements TerritoryModelCreatorEffect {
  const ModelCreatedEffect();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModelCreatedEffect);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TerritoryModelCreatorEffect.modelCreated()';
}


}




/// @nodoc


class ModelUpdatedEffect implements TerritoryModelCreatorEffect {
  const ModelUpdatedEffect();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModelUpdatedEffect);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TerritoryModelCreatorEffect.modelUpdated()';
}


}




// dart format on
