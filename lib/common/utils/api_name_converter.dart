import 'package:flutter/foundation.dart';

final class ApiNameConverter {
  static const int _maxApiNameLength = 50;

  static String labelToApiName(String label, {String prefix = 'f_', String suffix = '__c'}) {
    String text = transliterate(label);

    text = replaceSpecialChars(text);

    text = text.replaceAll(RegExp(r'[^A-Za-z0-9]+'), '_');

    text = text.replaceAll(RegExp(r'_+'), '_').replaceAll(RegExp(r'^_|_$'), '');

    text = text.toLowerCase();

    if (!RegExp(r'^[a-z]').hasMatch(text)) {
      text = prefix + text;
    }

    if (text.length > (_maxApiNameLength - suffix.length)) {
      final base = text.substring(0, 37);
      final hash = shortHash(label);

      text = '${base}_$hash';
    }

    text = text + suffix;

    return text;
  }

  @visibleForTesting
  static String transliterate(String input) {
    if (input.isEmpty) return input;

    final buffer = StringBuffer();

    const Map<String, String> map = {
      // Ukrainian
      'а': 'a', 'б': 'b', 'в': 'v', 'г': 'h', 'ґ': 'g',
      'д': 'd', 'е': 'e', 'є': 'ye', 'ж': 'zh', 'з': 'z',
      'и': 'y', 'і': 'i', 'ї': 'yi', 'й': 'i', 'к': 'k',
      'л': 'l', 'м': 'm', 'н': 'n', 'о': 'o', 'п': 'p',
      'р': 'r', 'с': 's', 'т': 't', 'у': 'u', 'ф': 'f',
      'х': 'kh', 'ц': 'ts', 'ч': 'ch', 'ш': 'sh', 'щ': 'shch',
      'ю': 'yu', 'я': 'ya',
      // Russian
      'ё': 'yo', 'ы': 'y', 'э': 'e', 'ъ': '',
      // Common
      'ь': '',
    };

    for (final ch in input.split('')) {
      final lower = ch.toLowerCase();
      final tr = map[lower] ?? ch;

      if (ch.toUpperCase() == ch && ch.toLowerCase() != ch) {
        if (tr.isNotEmpty) {
          buffer.write(tr[0].toUpperCase() + tr.substring(1));
        }
      } else {
        buffer.write(tr);
      }
    }

    return buffer.toString();
  }

  @visibleForTesting
  static String replaceSpecialChars(String input) {
    if (input.isEmpty) return input;
    final buffer = StringBuffer();

    const Map<String, String> special = {
      '(': 'lp',
      ')': 'rp',
      '!': 'bang',
      '?': 'q',
      '*': 'star',
      '-': 'dash',
      '"': 'quote',
      "'": 'apos',
      ':': 'colon',
      ';': 'semi',
      ' ': '_',
    };

    for (final ch in input.split('')) {
      if (special.containsKey(ch)) {
        buffer.write('_${special[ch]}_');
      } else if (RegExp(r'[A-Za-z0-9А-Яа-яЁёҐґЄєІіЇї]').hasMatch(ch)) {
        buffer.write(ch);
      } else {
        buffer.write('_u${ch.codeUnitAt(0).toRadixString(16)}_');
      }
    }

    return buffer.toString();
  }

  @visibleForTesting
  static String shortHash(String input) {
    final int hash = input.hashCode;
    return hash.toRadixString(16).padLeft(8, '0').substring(0, 8);
  }
}
