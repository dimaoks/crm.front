// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'display_format.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DisplayFormat {

 int get precision; int get scale;
/// Create a copy of DisplayFormat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisplayFormatCopyWith<DisplayFormat> get copyWith => _$DisplayFormatCopyWithImpl<DisplayFormat>(this as DisplayFormat, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayFormat&&(identical(other.precision, precision) || other.precision == precision)&&(identical(other.scale, scale) || other.scale == scale));
}


@override
int get hashCode => Object.hash(runtimeType,precision,scale);

@override
String toString() {
  return 'DisplayFormat(precision: $precision, scale: $scale)';
}


}

/// @nodoc
abstract mixin class $DisplayFormatCopyWith<$Res>  {
  factory $DisplayFormatCopyWith(DisplayFormat value, $Res Function(DisplayFormat) _then) = _$DisplayFormatCopyWithImpl;
@useResult
$Res call({
 int precision, int scale
});




}
/// @nodoc
class _$DisplayFormatCopyWithImpl<$Res>
    implements $DisplayFormatCopyWith<$Res> {
  _$DisplayFormatCopyWithImpl(this._self, this._then);

  final DisplayFormat _self;
  final $Res Function(DisplayFormat) _then;

/// Create a copy of DisplayFormat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? precision = null,Object? scale = null,}) {
  return _then(_self.copyWith(
precision: null == precision ? _self.precision : precision // ignore: cast_nullable_to_non_nullable
as int,scale: null == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DisplayFormat].
extension DisplayFormatPatterns on DisplayFormat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CurrencyDisplayFormat value)?  currency,TResult Function( DecimalDisplayFormat value)?  decimal,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CurrencyDisplayFormat() when currency != null:
return currency(_that);case DecimalDisplayFormat() when decimal != null:
return decimal(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CurrencyDisplayFormat value)  currency,required TResult Function( DecimalDisplayFormat value)  decimal,}){
final _that = this;
switch (_that) {
case CurrencyDisplayFormat():
return currency(_that);case DecimalDisplayFormat():
return decimal(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CurrencyDisplayFormat value)?  currency,TResult? Function( DecimalDisplayFormat value)?  decimal,}){
final _that = this;
switch (_that) {
case CurrencyDisplayFormat() when currency != null:
return currency(_that);case DecimalDisplayFormat() when decimal != null:
return decimal(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int precision,  int scale,  CurrencyCode currencyCode)?  currency,TResult Function( int precision,  int scale)?  decimal,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CurrencyDisplayFormat() when currency != null:
return currency(_that.precision,_that.scale,_that.currencyCode);case DecimalDisplayFormat() when decimal != null:
return decimal(_that.precision,_that.scale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int precision,  int scale,  CurrencyCode currencyCode)  currency,required TResult Function( int precision,  int scale)  decimal,}) {final _that = this;
switch (_that) {
case CurrencyDisplayFormat():
return currency(_that.precision,_that.scale,_that.currencyCode);case DecimalDisplayFormat():
return decimal(_that.precision,_that.scale);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int precision,  int scale,  CurrencyCode currencyCode)?  currency,TResult? Function( int precision,  int scale)?  decimal,}) {final _that = this;
switch (_that) {
case CurrencyDisplayFormat() when currency != null:
return currency(_that.precision,_that.scale,_that.currencyCode);case DecimalDisplayFormat() when decimal != null:
return decimal(_that.precision,_that.scale);case _:
  return null;

}
}

}

/// @nodoc


class CurrencyDisplayFormat extends DisplayFormat {
  const CurrencyDisplayFormat({this.precision = 18, this.scale = 2, this.currencyCode = CurrencyCode.usd}): super._();
  

@override@JsonKey() final  int precision;
@override@JsonKey() final  int scale;
@JsonKey() final  CurrencyCode currencyCode;

/// Create a copy of DisplayFormat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CurrencyDisplayFormatCopyWith<CurrencyDisplayFormat> get copyWith => _$CurrencyDisplayFormatCopyWithImpl<CurrencyDisplayFormat>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CurrencyDisplayFormat&&(identical(other.precision, precision) || other.precision == precision)&&(identical(other.scale, scale) || other.scale == scale)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode));
}


@override
int get hashCode => Object.hash(runtimeType,precision,scale,currencyCode);

@override
String toString() {
  return 'DisplayFormat.currency(precision: $precision, scale: $scale, currencyCode: $currencyCode)';
}


}

/// @nodoc
abstract mixin class $CurrencyDisplayFormatCopyWith<$Res> implements $DisplayFormatCopyWith<$Res> {
  factory $CurrencyDisplayFormatCopyWith(CurrencyDisplayFormat value, $Res Function(CurrencyDisplayFormat) _then) = _$CurrencyDisplayFormatCopyWithImpl;
@override @useResult
$Res call({
 int precision, int scale, CurrencyCode currencyCode
});




}
/// @nodoc
class _$CurrencyDisplayFormatCopyWithImpl<$Res>
    implements $CurrencyDisplayFormatCopyWith<$Res> {
  _$CurrencyDisplayFormatCopyWithImpl(this._self, this._then);

  final CurrencyDisplayFormat _self;
  final $Res Function(CurrencyDisplayFormat) _then;

/// Create a copy of DisplayFormat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? precision = null,Object? scale = null,Object? currencyCode = null,}) {
  return _then(CurrencyDisplayFormat(
precision: null == precision ? _self.precision : precision // ignore: cast_nullable_to_non_nullable
as int,scale: null == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as int,currencyCode: null == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as CurrencyCode,
  ));
}


}

/// @nodoc


class DecimalDisplayFormat extends DisplayFormat {
  const DecimalDisplayFormat({this.precision = 18, this.scale = 2}): super._();
  

@override@JsonKey() final  int precision;
@override@JsonKey() final  int scale;

/// Create a copy of DisplayFormat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DecimalDisplayFormatCopyWith<DecimalDisplayFormat> get copyWith => _$DecimalDisplayFormatCopyWithImpl<DecimalDisplayFormat>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DecimalDisplayFormat&&(identical(other.precision, precision) || other.precision == precision)&&(identical(other.scale, scale) || other.scale == scale));
}


@override
int get hashCode => Object.hash(runtimeType,precision,scale);

@override
String toString() {
  return 'DisplayFormat.decimal(precision: $precision, scale: $scale)';
}


}

/// @nodoc
abstract mixin class $DecimalDisplayFormatCopyWith<$Res> implements $DisplayFormatCopyWith<$Res> {
  factory $DecimalDisplayFormatCopyWith(DecimalDisplayFormat value, $Res Function(DecimalDisplayFormat) _then) = _$DecimalDisplayFormatCopyWithImpl;
@override @useResult
$Res call({
 int precision, int scale
});




}
/// @nodoc
class _$DecimalDisplayFormatCopyWithImpl<$Res>
    implements $DecimalDisplayFormatCopyWith<$Res> {
  _$DecimalDisplayFormatCopyWithImpl(this._self, this._then);

  final DecimalDisplayFormat _self;
  final $Res Function(DecimalDisplayFormat) _then;

/// Create a copy of DisplayFormat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? precision = null,Object? scale = null,}) {
  return _then(DecimalDisplayFormat(
precision: null == precision ? _self.precision : precision // ignore: cast_nullable_to_non_nullable
as int,scale: null == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
