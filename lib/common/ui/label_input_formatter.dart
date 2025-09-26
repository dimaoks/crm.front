import 'package:flutter/services.dart';

final class LabelInputFormatter extends TextInputFormatter {
  static final RegExp _pattern = RegExp(
    r"""^[a-zA-Zа-яА-ЯіІїЇєЄґҐ0-9_\- ()"!?*:;\'][a-zA-Zа-яА-ЯіІїЇєЄґҐ0-9_\- ()"!?*:;\']{0,60}$""",
  );

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) return newValue;

    return _pattern.hasMatch(newValue.text) ? newValue : oldValue;
  }
}
