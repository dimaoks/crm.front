import 'package:platform_admin/common/localization/localization.dart';
import 'package:platform_admin/data/model/user_dto.dart';
import 'package:platform_admin/data/network/localization_api.dart';
import 'package:platform_admin/data/network/user_api.dart';
import 'package:platform_admin/domain/model/language.dart';

final class L10n {
  static L10n? _instant;

  static Future<void> load({required LocalizationApi localizationApi, required UserApi userApi}) async {
    UserDto? user;
    Map<String, Map<String, String>>? localization;

    try {
      final results = await Future.wait([localizationApi.fetchLocalization(), userApi.getCurrentUser()]);

      user = results[1] is UserDto ? results[1] as UserDto : null;

      localization = results[0] is Map<String, Map<String, String>>?
          ? results[0] as Map<String, Map<String, String>>?
          : null;
      // ignore: avoid_catches_without_on_clauses
    } catch (_) {}

    _instant ??= L10n._(
      localization: localization?.map((key, value) => MapEntry(Language.from(key), value)),
      language: Language.from(user?.language),
    );
  }

  static String of(String key, [Map<String, dynamic>? params]) {
    final instant = _instant;
    if (instant == null) return key;

    String text = instant._get(key);

    params?.forEach((param, value) {
      text = text.replaceAll('{$param}', '$value');
    });

    return text;
  }

  L10n._({Map<Language, Map<String, String>>? localization, Language language = Language.en})
    : _localization = localization ?? {},
      _language = language;

  final Map<Language, Map<String, String>> _localization;
  final Language _language;

  String _get(String key) =>
      _localization[_language]?[key] ?? _localization[Language.en]?[key] ?? defLocalization[Language.en]?[key] ?? key;
}
