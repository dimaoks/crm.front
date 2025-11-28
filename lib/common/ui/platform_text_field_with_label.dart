import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/copy_button.dart';

class PlatformTextFieldWithLabel extends StatelessWidget {
  const PlatformTextFieldWithLabel({
    super.key,
    required this.label,
    this.minLines = 1,
    this.maxLines = 1,
    this.maxLength,
    this.required = false,
    this.readOnly = false,
    this.canCopy = false,
    this.hasError = false,
    this.initialValue,
    this.onChanged,
    this.controller,
    this.keyboardType,
    this.inputFormatters,
    this.notificationMessage,
  });

  final String label;
  final bool required;
  final ValueChanged<String>? onChanged;
  final int maxLines;
  final int minLines;
  final int? maxLength;
  final bool readOnly;
  final bool canCopy;

  final bool hasError;
  final String? notificationMessage;
  final String? initialValue;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderSide: BorderSide(color: hasError ? AppColorLight.pxAlert : AppColorLight.gray5, width: 1),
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
              text: label,
              style: AppTypography.pxBodyMedium.copyWith(color: hasError ? AppColorLight.pxAlert : AppColorLight.gray2),
              children: [
                if (required)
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
                initialValue: initialValue,
                minLines: minLines,
                maxLines: maxLines,

                onChanged: onChanged,
                readOnly: readOnly,
                maxLength: maxLength,
                canRequestFocus: !readOnly,
                controller: controller,
                keyboardType: keyboardType,
                inputFormatters: inputFormatters,
                buildCounter: (_, {required currentLength, required isFocused, required maxLength}) =>
                    const SizedBox.shrink(),
                decoration: InputDecoration(
                  focusColor: AppColorLight.gray4,
                  filled: canCopy || readOnly,
                  fillColor: AppColorLight.pxShadedBackground,
                  border: border,
                  enabledBorder: border,
                  focusedBorder: border,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                  constraints: BoxConstraints(
                    maxHeight: (32 * maxLines).toDouble(),
                    minHeight: (32 * minLines).toDouble(),
                  ),
                ),
                cursorHeight: 14,
                cursorWidth: 1,
                cursorColor: AppColorLight.gray2,
                expands: false,
                style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
              ),
            ),
            if (canCopy && controller != null)
              CopyButton(textToCopy: controller?.text ?? '', notificationMessage: notificationMessage),
          ],
        ),
      ],
    );
  }
}
