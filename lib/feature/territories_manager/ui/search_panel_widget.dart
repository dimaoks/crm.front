import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_icon_button.dart';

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
  State<SearchPanelWidget> createState() => _SearchPanelWidgetState();
}

class _SearchPanelWidgetState extends State<SearchPanelWidget> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  String _previousText = '';
  bool _isControllerOwned = false;

  @override
  void initState() {
    super.initState();
    _isControllerOwned = widget.controller == null;
    _controller = widget.controller ?? TextEditingController(text: widget.initialValue);
    _focusNode = FocusNode();
    _previousText = _controller.text;
  }

  @override
  void didUpdateWidget(SearchPanelWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (!oldWidget.isSearchActive && widget.isSearchActive && widget.enable) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _focusNode.requestFocus();
        }
      });
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    if (_isControllerOwned) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isSearchActive && widget.enable) {
      return _ActiveSearchField(
        controller: _controller,
        focusNode: _focusNode,
        minLines: widget.minLines,
        maxLines: widget.maxLines,
        hasError: widget.hasError,
        fillColor: widget.fillColor,
        filled: widget.filled,
        keyboardType: widget.keyboardType,
        inputFormatters: widget.inputFormatters,
        onChanged: _handleTextChanged,
        onClearSearch: _clearSearch,
      );
    }

    return _InactiveSearchButton(enable: widget.enable, onToggleSearch: _toggleSearch);
  }

  void _handleTextChanged(String value) {
    if (_previousText != value) {
      widget.onChanged?.call(value);
      _previousText = value;
    }
  }

  void _toggleSearch() {
    widget.onSearchActiveChanged(true);
  }

  void _clearSearch() {
    _controller.clear();

    if (_previousText.isNotEmpty) {
      widget.onChanged?.call('');
      _previousText = '';
    }

    widget.onSearchActiveChanged(false);
    FocusManager.instance.primaryFocus?.unfocus();
  }
}

// Active search field with text input
class _ActiveSearchField extends StatelessWidget {
  const _ActiveSearchField({
    required this.controller,
    required this.focusNode,
    required this.minLines,
    required this.maxLines,
    required this.hasError,
    required this.fillColor,
    required this.filled,
    required this.keyboardType,
    required this.inputFormatters,
    required this.onChanged,
    required this.onClearSearch,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final int minLines;
  final int maxLines;
  final bool hasError;
  final Color fillColor;
  final bool filled;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String> onChanged;
  final VoidCallback onClearSearch;

  OutlineInputBorder _buildBorder() => OutlineInputBorder(
    borderSide: BorderSide(color: hasError ? AppColorLight.pxAlert : AppColorLight.gray5, width: 1),
    borderRadius: BorderRadius.circular(4),
  );

  @override
  Widget build(BuildContext context) {
    final border = _buildBorder();

    return Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        Expanded(
          child: TextFormField(
            controller: controller,
            focusNode: focusNode,
            minLines: minLines,
            maxLines: maxLines,
            keyboardType: keyboardType,
            inputFormatters: inputFormatters,
            onChanged: onChanged,
            onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
            decoration: InputDecoration(
              focusColor: AppColorLight.gray4,
              fillColor: fillColor,
              filled: filled,
              border: border,
              enabledBorder: border,
              focusedBorder: border,
              hintText: L10n.of('ADMIN_TOOL.PLATFORM.SEARCH'),
              contentPadding: const EdgeInsets.symmetric(horizontal: 8).copyWith(bottom: 4),
              constraints: BoxConstraints(maxHeight: (32 * minLines).toDouble()),
              floatingLabelBehavior: FloatingLabelBehavior.always,
              suffixIcon: _ClearButton(onTap: onClearSearch),
              suffixIconConstraints: const BoxConstraints(maxHeight: 24, maxWidth: 24),
            ),
            cursorHeight: 14,
            cursorWidth: 1,
            cursorColor: AppColorLight.gray2,
            expands: false,
            style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
          ),
        ),
      ],
    );
  }
}

// Clear button for active search field
class _ClearButton extends StatelessWidget {
  const _ClearButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Padding(padding: const EdgeInsets.only(right: 8), child: Assets.icons.close.svg(width: 24, height: 24)),
  );
}

// Inactive search button
class _InactiveSearchButton extends StatelessWidget {
  const _InactiveSearchButton({required this.enable, required this.onToggleSearch});

  final bool enable;
  final VoidCallback onToggleSearch;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.max,
    children: [
      const Spacer(),
      PlatformIconButton(svgImage: Assets.icons.search, onPressed: enable ? onToggleSearch : null),
    ],
  );
}
