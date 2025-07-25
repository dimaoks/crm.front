import 'package:flutter/material.dart';

class CheckboxField extends StatelessWidget {
  const CheckboxField({
    super.key,
    required this.name,
    required this.value,
    required this.onChanged,
    required this.hint,
  });

  final String name;
  final bool value;
  final ValueChanged<bool?> onChanged;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        Text(name),
        Checkbox(value: value, onChanged: onChanged),
        Text(hint),
      ],
    );
  }
}
