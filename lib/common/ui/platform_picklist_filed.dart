import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/add_button.dart';
import 'package:platform_admin/common/ui/platform_label.dart';
import 'package:platform_admin/domain/model/picklist.dart';
import 'package:platform_admin/domain/model/picklist_option.dart';

class PlatformPicklistField extends StatefulWidget {
  const PlatformPicklistField({
    super.key,
    required this.label,
    required this.value,
    required this.emptyListPlaceholder,
    required this.onChanged,
    required this.onAddPicklistOption,
    required this.onRemovePicklistOption,
    required this.alreadyCreated,
    this.required = false,
    this.hasDefault = false,
  });

  final String label;
  final ValueChanged<Picklist?> onChanged;
  final ValueChanged<String> onAddPicklistOption;
  final ValueChanged<PicklistOption> onRemovePicklistOption;
  final Picklist value;
  final bool hasDefault;
  final bool required;
  final String emptyListPlaceholder;
  final bool alreadyCreated;

  @override
  State<PlatformPicklistField> createState() => _PlatformPicklistFieldState();
}

class _PlatformPicklistFieldState extends State<PlatformPicklistField> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(borderSide: BorderSide(color: AppColorLight.gray5, width: 1));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // PlatformDropdownField(
        //   label: widget.label,
        //   items: widget.items,
        //   required: widget.required,
        //   hintText: 'Create a custom set…',
        //   value: widget.value,
        //   itemBuilder: (item) => Padding(
        //     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        //     child: Text(item.name, style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1)),
        //   ),
        //   labelBuilder: (item) => item?.name,
        //   onChanged: widget.onChanged,
        //   headerBuilder: (_, close) => Column(
        //     crossAxisAlignment: CrossAxisAlignment.stretch,
        //     children: [
        //       GestureDetector(
        //         onTap: () {
        //           widget.onChanged(Picklist.empty());
        //           close();
        //         },
        //         child: Padding(
        //           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        //           child: Text(
        //             'Create a custom set…',
        //             style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1),
        //           ),
        //         ),
        //       ),
        //       const PlatformDivider(height: 4, thickness: 4),
        //     ],
        //   ),
        // ),
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Text.rich(
            TextSpan(
              text: L10n.of('ADMIN_TOOL.PLATFORM.VALUES'),
              style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray2),
              children: [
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
        AnimatedCrossFade(
          firstChild: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Wrap(
              spacing: 8,
              runSpacing: 12,
              children: [
                for (int i = 0; i < widget.value.options.length; i++)
                  PlatformLabel(
                    text: widget.value.options[i].name,
                    isDefault: i == 0 && widget.hasDefault,
                    onRemove: (widget.alreadyCreated && widget.value.options.length > 1 || !widget.alreadyCreated)
                        ? () => widget.onRemovePicklistOption(widget.value.options[i])
                        : null,
                  ),
              ],
            ),
          ),
          secondChild: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(widget.emptyListPlaceholder, style: AppTypography.pxBody.copyWith(color: AppColorLight.gray2)),
          ),
          crossFadeState: widget.value.options.isNotEmpty ? CrossFadeState.showFirst : CrossFadeState.showSecond,
          duration: Durations.medium1,
        ),
        AnimatedCrossFade(
          firstChild: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                spacing: 4,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _controller,
                      decoration: const InputDecoration(
                        focusColor: AppColorLight.gray4,
                        fillColor: AppColorLight.pxShadedBackground,
                        border: border,
                        enabledBorder: border,
                        focusedBorder: border,
                        contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                        constraints: BoxConstraints(maxHeight: 32),
                      ),
                      maxLength: 254,
                      buildCounter: (context, {required currentLength, required isFocused, required maxLength}) =>
                          const SizedBox.shrink(),
                      cursorHeight: 14,
                      cursorWidth: 1,
                      cursorColor: AppColorLight.gray2,
                      expands: false,
                      onFieldSubmitted: (value) {
                        if (value.trim().isNotEmpty) widget.onAddPicklistOption(value.trim());
                        _controller.clear();
                      },
                      style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
                    ),
                  ),
                  AddButton(
                    text: L10n.of('ADMIN_TOOL.PLATFORM.ADD'),
                    border: Border.all(color: AppColorLight.pxAction),
                    onPressed: () {
                      final value = _controller.text.trim();
                      if (value.isNotEmpty) widget.onAddPicklistOption(value);
                      _controller.clear();
                    },
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(top: 2, left: 8),
                child: Text(
                  L10n.of('ADMIN_TOOL.PLATFORM.MULTIPLE_VALUES_HINT'),
                  style: AppTypography.pxFinePrint.copyWith(color: AppColorLight.gray3),
                ),
              ),
            ],
          ),
          secondChild: const SizedBox.shrink(),
          crossFadeState: widget.value.id.isEmpty ? CrossFadeState.showFirst : CrossFadeState.showSecond,
          duration: Durations.medium1,
        ),
      ],
    );
  }
}
