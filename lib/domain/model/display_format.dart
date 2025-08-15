import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/currency_code.dart';

part 'display_format.freezed.dart';

@freezed
sealed class DisplayFormat with _$DisplayFormat {
  const DisplayFormat._();

  const factory DisplayFormat.currency({
    @Default(18) int precision,
    @Default(2) int scale,
    @Default(CurrencyCode.usd) CurrencyCode currencyCode,
  }) = CurrencyDisplayFormat;

  const factory DisplayFormat.decimal({@Default(18) int precision, @Default(2) int scale}) = DecimalDisplayFormat;

  String get name => switch (this) {
    CurrencyDisplayFormat() => 'Currency',
    DecimalDisplayFormat() => 'Decimal',
  };
}
