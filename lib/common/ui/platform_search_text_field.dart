import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

class PlatformSearchTextField extends StatelessWidget {
  const PlatformSearchTextField({
    super.key,
    this.onChanged,
    this.maxLines = 1,
    this.minLines = 1,
    this.hasError = false,
    this.initialValue,
    this.keyboardType,
    this.inputFormatters,
    this.controller,
  });

  final ValueChanged<String>? onChanged;
  final int maxLines;
  final int minLines;

  final bool hasError;
  final String? initialValue;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderSide: BorderSide(color: hasError ? AppColorLight.pxAlert : AppColorLight.gray5, width: 1),
    );

    return TextFormField(
      initialValue: initialValue,
      minLines: minLines,
      maxLines: maxLines,
      onChanged: onChanged,
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        focusColor: AppColorLight.gray4,
        fillColor: AppColorLight.pxShadedBackground,
        border: border,
        enabledBorder: border,
        hintText: L10n.of('ADMIN_TOOL.PLATFORM.SEARCH'),
        focusedBorder: border,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8).copyWith(bottom: 4),
        constraints: BoxConstraints(maxHeight: (32 * minLines).toDouble()),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        suffixIcon: Padding(
          padding: const EdgeInsets.only(right: 8),
          child: Assets.icons.search.svg(width: 18, height: 18),
        ),
        suffixIconConstraints: const BoxConstraints(maxHeight: 18, maxWidth: 26),
      ),

      cursorHeight: 14,
      cursorWidth: 1,
      cursorColor: AppColorLight.gray2,
      expands: false,
      style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
    );
  }
}
