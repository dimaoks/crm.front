enum CurrencyCode {
  usd,
  eur,
  uah;

  String toJson() => switch (this) {
    CurrencyCode.usd => 'USD',
    CurrencyCode.eur => 'EUR',
    CurrencyCode.uah => 'UAH',
  };
}
