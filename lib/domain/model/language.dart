enum Language {
  ru,
  pl,
  pt,
  tr,
  kk,
  ro,
  bg,
  uk,
  en,
  es,
  uz;

  factory Language.from(String? locale) =>
      Language.values.firstWhere((e) => e.name == locale, orElse: () => Language.en);
}
