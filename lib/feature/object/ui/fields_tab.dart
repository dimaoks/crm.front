import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/delete_dialog.dart';
import 'package:platform_admin/common/ui/platform_divider.dart';
import 'package:platform_admin/common/ui/table_header.dart';
import 'package:platform_admin/domain/model/deploy_action.dart';
import 'package:platform_admin/domain/model/field_metadata.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/domain/model/table_item_config.dart';
import 'package:platform_admin/feature/field_creator/di/field_creator_scope.dart';
import 'package:platform_admin/feature/field_creator/ui/field_creator_screen.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification_bloc.dart';
import 'package:platform_admin/feature/object/bloc/object_bloc.dart';
import 'package:platform_admin/feature/object/bloc/object_event.dart';
import 'package:platform_admin/feature/object/data/object_cell_type.dart';
import 'package:platform_admin/feature/object/ui/field_item.dart';

class FieldsTab extends StatefulWidget {
  const FieldsTab({super.key, required this.object, this.selectedField});

  final ObjectMetadata object;
  final FieldMetadata? selectedField;

  @override
  State<FieldsTab> createState() => _FieldsTabState();
}

class _FieldsTabState extends State<FieldsTab> {
  final ValueNotifier<double> _scrollPosition = ValueNotifier(0);

  @override
  void dispose() {
    _scrollPosition.dispose();
    super.dispose();
  }

  void _showFieldCreatorOverlay({FieldMetadata? field}) => showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.transparent,
    useRootNavigator: false,
    builder: (_) => BlocProvider.value(
      value: context.read<AppNotificationBloc>(),
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: Align(
          alignment: Alignment.centerRight,
          child: Container(
            width: MediaQuery.of(context).size.width * 0.4,
            height: MediaQuery.of(context).size.height,
            padding: const EdgeInsets.only(right: 16, top: 16, bottom: 16),
            decoration: const BoxDecoration(
              boxShadow: [BoxShadow(color: Color(0x1A020242), blurRadius: 48, offset: Offset(0, 4))],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: FieldCreatorScope(
                field: field,
                child: FieldCreatorScreen(
                  onFieldCreated: (fieldConfiguration) => context.read<ObjectBloc>().add(
                    ObjectEvent.deployField(field: fieldConfiguration, action: DeployAction.create),
                  ),
                  onFieldUpdated: (value) => context.read<ObjectBloc>().add(
                    ObjectEvent.deployField(field: value, action: DeployAction.update),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      const double dividerWidth = 2;
      final calculatedColumnWidth = max(((constraints.maxWidth - (dividerWidth * 3)) / 3).floor(), 300).toDouble();

      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    L10n.of('ADMIN_TOOL.PLATFORM.OBJECT_FIELDS', {'label': widget.object.label}),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.pxH1.copyWith(color: AppColorLight.gray2),
                  ),
                ),
                Expanded(
                  child: AnimatedOpacity(
                    opacity: widget.selectedField != null ? 1 : 0,
                    duration: Durations.short3,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () => _showFieldCreatorOverlay(field: widget.selectedField),
                          child: Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: Assets.icons.pencil.svg(width: 24, height: 24),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (_) => DeleteDialog(
                                onDelete: () {
                                  final selectedField = widget.selectedField;
                                  if (!mounted || selectedField == null) return;

                                  context.read<ObjectBloc>().add(ObjectEvent.deleteField(field: selectedField));
                                },
                              ),
                              barrierColor: AppColorLight.pxShadedBackground.withAlpha(0x59),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: Assets.icons.trash.svg(width: 24, height: 24),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: _showFieldCreatorOverlay,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: Row(
                            spacing: 4,
                            children: [
                              Assets.icons.plus.svg(width: 24, height: 24),
                              Text(
                                L10n.of('ADMIN_TOOL.PLATFORM.ADD'),
                                style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.pxAction),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                color: AppColorLight.foregroundWhite,
                boxShadow: const [BoxShadow(color: Color(0x1A020242), blurRadius: 48, offset: Offset(0, 4))],
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColorLight.foregroundWhite),
              ),
              child: Column(
                children: [
                  TableHeader<ObjectCellType>(
                    headers: [
                      TableItemConfig<ObjectCellType>(width: calculatedColumnWidth, type: ObjectCellType.label),
                      TableItemConfig<ObjectCellType>(width: calculatedColumnWidth, type: ObjectCellType.apiName),
                      TableItemConfig<ObjectCellType>(width: calculatedColumnWidth, type: ObjectCellType.type),
                    ],
                    cellBuilder: (type) => switch (type) {
                      ObjectCellType.label => _Header(
                        width: calculatedColumnWidth,
                        title: L10n.of('ADMIN_TOOL.PLATFORM.FIELD_LABEL'),
                        hasCheckbox: true,
                      ),
                      ObjectCellType.apiName => _Header(
                        width: calculatedColumnWidth,
                        title: L10n.of('ADMIN_TOOL.PLATFORM.API_NAME'),
                      ),
                      ObjectCellType.type => _Header(
                        width: calculatedColumnWidth,
                        title: L10n.of('ADMIN_TOOL.PLATFORM.TYPE'),
                      ),
                    },
                    scrollPosition: _scrollPosition,
                  ),
                  Expanded(
                    child: ListView.separated(
                      itemBuilder: (context, index) => FieldItem(
                        item: widget.object.fields![index],
                        selected: widget.selectedField?.apiName == widget.object.fields![index].apiName,
                        nameWidth: calculatedColumnWidth,
                        apiNameWidth: calculatedColumnWidth,
                        typeWidth: calculatedColumnWidth,
                        scrollPosition: _scrollPosition,
                      ),
                      separatorBuilder: (context, index) => const PlatformDivider(height: 1, thickness: 1),
                      itemCount: widget.object.fields?.length ?? 0,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    },
  );
}

class _Header extends StatelessWidget {
  const _Header({required this.width, required this.title, this.hasCheckbox = false});

  final double width;
  final String title;
  final bool hasCheckbox;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        spacing: 8,
        children: [
          if (hasCheckbox)
            Checkbox(
              value: false,
              onChanged: null,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
              fillColor: WidgetStateProperty.all(AppColorLight.foregroundWhite),
            ),
          Expanded(
            child: Text(title, style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1)),
          ),
        ],
      ),
    ),
  );
}
