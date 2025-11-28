import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

class PlatformTextField extends StatefulWidget {
  const PlatformTextField({
    super.key,
    this.onChanged,
    this.maxLines = 1,
    this.minLines = 1,
    this.hasError = false,
    this.fillColor = AppColorLight.pxShadedBackground,
    this.filled = false,
    this.initialValue,
    this.keyboardType,
    this.inputFormatters,
    this.controller,
  });

  final ValueChanged<String>? onChanged;
  final int maxLines;
  final int minLines;

  final Color fillColor;
  final bool filled;

  final bool hasError;
  final String? initialValue;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final TextEditingController? controller;

  @override
  State<PlatformTextField> createState() => _PlatformTextFieldState();
}

class _PlatformTextFieldState extends State<PlatformTextField> {
  late final border = OutlineInputBorder(
    borderSide: BorderSide(color: widget.hasError ? AppColorLight.pxAlert : AppColorLight.gray5, width: 1),
  );

  late final _controller = widget.controller ?? TextEditingController();

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextFormField(
    initialValue: widget.initialValue,
    minLines: widget.minLines,
    maxLines: widget.maxLines,
    onChanged: (value) => widget.onChanged?.call(value),
    controller: _controller,
    keyboardType: widget.keyboardType,
    inputFormatters: widget.inputFormatters,
    decoration: InputDecoration(
      focusColor: AppColorLight.gray4,
      fillColor: widget.fillColor,
      filled: widget.filled,
      border: border,
      enabledBorder: border,
      focusedBorder: border,
      contentPadding: const EdgeInsets.symmetric(horizontal: 8).copyWith(bottom: 4),
      constraints: BoxConstraints(maxHeight: (32 * widget.minLines).toDouble()),
      floatingLabelBehavior: FloatingLabelBehavior.always,
    ),
    cursorHeight: 14,
    cursorWidth: 1,
    cursorColor: AppColorLight.gray2,
    expands: false,
    style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
  );
}
