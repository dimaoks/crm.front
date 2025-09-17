import 'package:flutter/services.dart';

final class MaxValueInputFormatter extends TextInputFormatter {
  static final RegExp _pattern = RegExp(r'^[0-9]*$');
  MaxValueInputFormatter(this.maxValue);

  final int maxValue;

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) return newValue;

    if (!_pattern.hasMatch(newValue.text)) return oldValue;

    final value = int.tryParse(newValue.text);
    if (value != null && value > maxValue) return oldValue;

    return newValue.copyWith(text: value.toString());
  }
}
