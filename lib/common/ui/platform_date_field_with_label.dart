import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_filled_button_color_scheme.dart';
import 'package:platform_admin/common/ui/platform_icon_button.dart';

class PlatformDateFieldWithLabel extends StatefulWidget {
  const PlatformDateFieldWithLabel({
    super.key,
    required this.label,
    this.required = false,
    this.readOnly = false,
    this.hasError = false,
    this.initialDate,
    this.onChanged,
    this.firstDate,
    this.lastDate,
  });

  final String label;
  final bool required;
  final bool readOnly;
  final bool hasError;
  final DateTime? initialDate;
  final ValueChanged<DateTime?>? onChanged;
  final DateTime? firstDate;
  final DateTime? lastDate;

  @override
  State<PlatformDateFieldWithLabel> createState() => _PlatformDateFieldWithLabelState();
}

class _PlatformDateFieldWithLabelState extends State<PlatformDateFieldWithLabel> {
  late final TextEditingController _controller;
  DateTime? _selectedDate;
  DateTime? _lastNotifiedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
    _lastNotifiedDate = widget.initialDate;
    final initialText = _selectedDate != null ? _formatDate(_selectedDate!) : '';
    _controller = TextEditingController(text: initialText);
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderSide: BorderSide(color: widget.hasError ? AppColorLight.pxAlert : AppColorLight.gray5, width: 1),
      borderRadius: BorderRadius.circular(4),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 4,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Text.rich(
            TextSpan(
              text: widget.label,
              style: AppTypography.pxBodyMedium.copyWith(
                color: widget.hasError ? AppColorLight.pxAlert : AppColorLight.gray2,
              ),
              children: [
                if (widget.required)
                  WidgetSpan(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 2),
                      child: Assets.icons.required.svg(width: 12, height: 12),
                    ),
                    alignment: PlaceholderAlignment.top,
                  ),
              ],
            ),
          ),
        ),
        Row(
          spacing: 4,
          children: [
            Expanded(
              child: TextFormField(
                controller: _controller,
                readOnly: widget.readOnly,
                keyboardType: TextInputType.number,
                inputFormatters: [DateInputFormatter()],
                decoration: InputDecoration(
                  hintText: 'DD.MM.YYYY',
                  hintStyle: AppTypography.pxBody.copyWith(color: AppColorLight.gray4),
                  border: border,
                  enabledBorder: border,
                  focusedBorder: border,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                  constraints: const BoxConstraints(maxHeight: 32, minHeight: 32),
                ),
                cursorHeight: 14,
                cursorWidth: 1,
                cursorColor: AppColorLight.gray2,
                style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
              ),
            ),
            PlatformIconButton(
              onPressed: _showDatePicker,
              svgImage: Assets.icons.calendar,
              svgActiveColor: AppColorLight.foregroundWhite,
              colorScheme: PlatformFilledButtonColorScheme.blue,
            ),
          ],
        ),
      ],
    );
  }

  String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';

  void _onTextChanged() {
    final text = _controller.text;

    // If text is empty, clear the date
    if (text.isEmpty) {
      if (_lastNotifiedDate != null) {
        setState(() {
          _selectedDate = null;
        });
        _lastNotifiedDate = null;
        widget.onChanged?.call(null);
      }
      return;
    }

    // If text is complete (DD.MM.YYYY = 10 characters)
    if (text.length == 10) {
      final date = _parseDate(text);

      if (date != null) {
        // Valid date
        if (_lastNotifiedDate != date) {
          setState(() {
            _selectedDate = date;
          });
          _lastNotifiedDate = date;
          widget.onChanged?.call(date);
        }
      } else {
        // Invalid date (complete but not valid)
        if (_lastNotifiedDate != null) {
          setState(() {
            _selectedDate = null;
          });
          _lastNotifiedDate = null;
          widget.onChanged?.call(null);
        }
      }
    } else {
      // Text is incomplete
      if (_lastNotifiedDate != null) {
        setState(() {
          _selectedDate = null;
        });
        _lastNotifiedDate = null;
        widget.onChanged?.call(null);
      }
    }
  }

  DateTime? _parseDate(String text) {
    if (text.length != 10) return null;

    final parts = text.split('.');
    if (parts.length != 3) return null;

    try {
      final day = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final year = int.parse(parts[2]);

      // Basic validation
      if (day < 1 || day > 31) return null;
      if (month < 1 || month > 12) return null;
      if (year < 1000 || year > 9999) return null;

      // Try to create the date - will throw if invalid (e.g., Feb 30)
      final date = DateTime(year, month, day);

      // Additional validation: check if the date components match
      // (handles cases like Feb 30 which DateTime converts to Mar 2)
      if (date.day != day || date.month != month || date.year != year) {
        return null;
      }

      return date;
    } on FormatException catch (_) {
      return null;
    }
  }

  Future<void> _showDatePicker() async {
    if (widget.readOnly) return;

    final firstDate = widget.firstDate ?? DateTime(1900);
    final lastDate = widget.lastDate ?? DateTime(2100);

    // Ensure initialDate is within the valid range
    DateTime initialDate;
    if (_selectedDate != null) {
      if (_selectedDate!.isBefore(firstDate)) {
        initialDate = firstDate;
      } else if (_selectedDate!.isAfter(lastDate)) {
        initialDate = lastDate;
      } else {
        initialDate = _selectedDate!;
      }
    } else {
      final now = DateTime.now();
      if (now.isBefore(firstDate)) {
        initialDate = firstDate;
      } else if (now.isAfter(lastDate)) {
        initialDate = lastDate;
      } else {
        initialDate = now;
      }
    }

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (picked != null) {
      final formattedText = _formatDate(picked);
      setState(() {
        _selectedDate = picked;
        _controller.text = formattedText;
      });
      _lastNotifiedDate = picked;
      widget.onChanged?.call(picked);
    }
  }
}

class DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final text = newValue.text;

    // Remove all non-digits
    final digitsOnly = text.replaceAll(RegExp(r'\D'), '');

    // Limit to 8 digits
    final limitedDigits = digitsOnly.substring(0, digitsOnly.length > 8 ? 8 : digitsOnly.length);

    // Build formatted string
    final buffer = StringBuffer();
    for (int i = 0; i < limitedDigits.length; i++) {
      if (i == 2 || i == 4) {
        buffer.write('.');
      }
      buffer.write(limitedDigits[i]);
    }

    final formatted = buffer.toString();

    // Calculate cursor position
    final cursorPosition = formatted.length;

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: cursorPosition),
    );
  }
}
