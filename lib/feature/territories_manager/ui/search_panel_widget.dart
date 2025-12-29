import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/svg_button.dart';

class SearchPanelWidget extends StatefulWidget {
  const SearchPanelWidget({
    super.key,
    required this.enable,
    required this.isSearchActive,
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
    required this.onSearchActiveChanged,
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

  final bool enable;
  final bool isSearchActive;
  final ValueChanged<bool> onSearchActiveChanged;

  @override
  State<SearchPanelWidget> createState() => _PlatformSearchTextFieldState();
}

class _PlatformSearchTextFieldState extends State<SearchPanelWidget> {
  late final border = OutlineInputBorder(
    borderSide: BorderSide(color: widget.hasError ? AppColorLight.pxAlert : AppColorLight.gray5, width: 1),
    borderRadius: BorderRadius.circular(4),
  );

  late final _controller = widget.controller ?? TextEditingController();
  late final _focusNode = FocusNode();

  String _previousText = '';

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isSearchActive && widget.enable) {
      return Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: SizedBox(
              child: TextFormField(
                initialValue: widget.initialValue,
                minLines: widget.minLines,
                maxLines: widget.maxLines,
                onChanged: (value) {
                  if (_previousText != value) {
                    widget.onChanged?.call(value);
                    _previousText = value;
                  }
                },
                controller: _controller,
                focusNode: _focusNode,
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
                    onTap: _clearSearch,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Assets.icons.close.svg(width: 24, height: 24),
                    ),
                  ),
                  suffixIconConstraints: const BoxConstraints(maxHeight: 24, maxWidth: 24),
                ),
                cursorHeight: 14,
                cursorWidth: 1,
                cursorColor: AppColorLight.gray2,
                expands: false,
                //onTap: () => _changeCanCleanContent(_controller.text.isNotEmpty),
                onTapOutside: (_) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
              ),
            ),
          ),
        ],
      );
    } else {
      return Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          const Spacer(),
          SvgButton(svgImage: Assets.icons.search, onPressed: widget.enable ? _toggleSearch : null),
        ],
      );
    }
  }

  void _toggleSearch() {
    widget.onSearchActiveChanged(true);
    _focusNode.requestFocus();
  }

  void _clearSearch() {
    _controller.clear();

    if (_previousText != '') {
      widget.onChanged?.call('');
      _previousText = '';
    }

    widget.onSearchActiveChanged(false);
    FocusManager.instance.primaryFocus?.unfocus();
  }
}
