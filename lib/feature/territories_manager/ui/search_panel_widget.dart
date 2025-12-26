import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';

class SearchPanelWidget extends StatefulWidget {
  const SearchPanelWidget({
    super.key,
    required this.searchActive,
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

  final bool searchActive;

  @override
  State<SearchPanelWidget> createState() => _PlatformSearchTextFieldState();
}

class _PlatformSearchTextFieldState extends State<SearchPanelWidget> {
  late bool canCleanContent = widget.initialValue?.isNotEmpty ?? false;

  void _changeCanCleanContent(bool canClean) {
    if (canCleanContent != canClean) {
      setState(() {
        canCleanContent = canClean;
      });
    }
  }

  late final border = OutlineInputBorder(
    borderSide: BorderSide(color: widget.hasError ? AppColorLight.pxAlert : AppColorLight.gray5, width: 1),
    borderRadius: BorderRadius.circular(4),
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
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.max,
    children: [
      Expanded(
        child: SizedBox(
          child: TextFormField(
            initialValue: widget.initialValue,
            minLines: widget.minLines,
            maxLines: widget.maxLines,
            onChanged: (value) {
              widget.onChanged?.call(value);
              _changeCanCleanContent(value.isNotEmpty);
            },
            controller: _controller,
            keyboardType: widget.keyboardType,
            inputFormatters: widget.inputFormatters,
            decoration: InputDecoration(
              focusColor: AppColorLight.gray4,
              fillColor: widget.fillColor,
              filled: widget.filled,
              border: border,
              enabledBorder: border,
              hintText: L10n.of('ADMIN_TOOL.PLATFORM.SEARCH'),
              focusedBorder: border,
              contentPadding: const EdgeInsets.symmetric(horizontal: 8).copyWith(bottom: 4),
              constraints: BoxConstraints(maxHeight: (32 * widget.minLines).toDouble()),
              floatingLabelBehavior: FloatingLabelBehavior.always,
              suffixIcon: GestureDetector(
                onTap: () {
                  if (canCleanContent) {
                    _controller.clear();
                    _changeCanCleanContent(false);
                    widget.onChanged?.call('');
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: canCleanContent
                      ? Assets.icons.close.svg(width: 24, height: 24)
                      : Assets.icons.search.svg(width: 24, height: 24),
                ),
              ),
              suffixIconConstraints: const BoxConstraints(maxHeight: 24, maxWidth: 24),
            ),
            cursorHeight: 14,
            cursorWidth: 1,
            cursorColor: AppColorLight.gray2,
            expands: false,
            onTap: () => _changeCanCleanContent(_controller.text.isNotEmpty),
            onTapOutside: (_) {
              FocusManager.instance.primaryFocus?.unfocus();
            },
            style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
          ),
        ),
      ),
      // SvgButton(
      //   svgImage: Assets.icons.search,
      //   onPressed: widget.searchActive
      //       ? () {
      //           // TODO: Implement search functionality
      //         }
      //       : null,
      // ),
    ],
  );
}
