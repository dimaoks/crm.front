import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/svg_button.dart';
import 'package:platform_admin/domain/model/territories/territory_list_item_model.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/feature/territories_manager/ui/delete_territory_dialog.dart';

class TerritoriesWidget extends StatelessWidget {
  final TerritoryModel territory;
  final List<TerritoryListItemModel> items;

  const TerritoriesWidget({super.key, required this.territory, required this.items});

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final apiNameWidth = constraints.maxWidth * 0.2;
      final maxOffestValue = constraints.maxWidth * 0.5;

      return Column(
        children: [
          _Header(apiNameWidth: apiNameWidth - 16, actionsWidth: 220),
          Container(height: 4, color: AppColorLight.gray5),
          Expanded(
            child: ScrollConfiguration(
              behavior: ScrollConfiguration.of(
                context,
              ).copyWith(dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse}, scrollbars: false),
              child: Scrollbar(
                thumbVisibility: true,
                child: ListView.separated(
                  padding: const EdgeInsets.only(right: 16),
                  itemCount: items.length,
                  separatorBuilder: (context, index) => Container(height: 4, color: AppColorLight.gray5),
                  itemBuilder: (context, index) => CustomExpansionTile(
                    item: items[index],
                    level: 0,
                    apiNameWidth: apiNameWidth,
                    maxOffestValue: maxOffestValue,
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    },
  );
}

class _Header extends StatelessWidget {
  const _Header({required this.apiNameWidth, required this.actionsWidth});

  final double apiNameWidth;
  final double actionsWidth;

  @override
  Widget build(BuildContext context) => Container(
    height: 50,
    color: AppColorLight.pxHoverAccent,
    child: Row(
      children: [
        const SizedBox(width: 16),
        Expanded(
          flex: 1,
          child: Text(
            'Territory',
            style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Container(height: 18, width: 2, color: AppColorLight.gray5, margin: const EdgeInsets.only(left: 16, right: 16)),
        Expanded(
          flex: 0,
          child: SizedBox(
            width: apiNameWidth,
            child: Text(
              'API Name',
              style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        Container(height: 18, width: 2, color: AppColorLight.gray5, margin: const EdgeInsets.only(left: 16, right: 16)),
        Expanded(
          flex: 0,
          child: SizedBox(
            width: actionsWidth,
            child: Text(
              'Actions',
              style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    ),
  );
}

class CustomExpansionTile extends StatefulWidget {
  const CustomExpansionTile({
    super.key,
    required this.item,
    required this.level,
    required this.apiNameWidth,
    required this.maxOffestValue,
  });

  final TerritoryListItemModel item;
  final double apiNameWidth;
  final double maxOffestValue;
  final int level;

  @override
  State<CustomExpansionTile> createState() => _CustomExpansionTileState();
}

class _CustomExpansionTileState extends State<CustomExpansionTile> with AutomaticKeepAliveClientMixin {
  bool _isExpanded = false;

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      super.build(context);

      final offset = min(widget.maxOffestValue, (widget.level + 1) * 32.0);
      return ExpansionTile(
        key: ValueKey(widget.item.id),
        backgroundColor: AppColorLight.foregroundWhite,
        collapsedBackgroundColor: AppColorLight.foregroundWhite,
        controlAffinity: ListTileControlAffinity.leading,
        enabled: widget.item.hasChild,
        leading: widget.item.hasChild
            ? AnimatedRotation(
                turns: _isExpanded ? 0.25 : 0,
                duration: const Duration(milliseconds: 200),
                child: Assets.icons.caretRight.svg(width: 18, height: 18),
              )
            : const SizedBox.shrink(),
        shape: widget.level == 0
            ? const RoundedRectangleBorder(side: BorderSide.none)
            : const Border(top: BorderSide(color: AppColorLight.gray3, width: 1)),
        collapsedShape: widget.level == 0
            ? const RoundedRectangleBorder(side: BorderSide.none)
            : const Border(top: BorderSide(color: AppColorLight.gray3, width: 1)),
        tilePadding: const EdgeInsets.only(left: 16, right: 8),
        title: Row(
          children: [
            Expanded(
              flex: 1,
              child: Text(
                widget.item.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: _isExpanded
                    ? AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1)
                    : AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
              ),
            ),
            Expanded(
              flex: 0,
              child: SizedBox(
                width: widget.apiNameWidth,
                child: Text(
                  widget.item.id,
                  style: AppTypography.pxBody.copyWith(color: AppColorLight.gray1),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgButton(
              svgImage: Assets.icons.plus,
              onPressed: () {
                // TODO: Implement add sub-territory functionality
              },
            ),
            const SizedBox(width: 32),
            SvgButton(
              svgImage: Assets.icons.info,
              onPressed: () {
                // TODO: Show info about the territory
              },
            ),
            const SizedBox(width: 16),
            SvgButton(
              svgImage: Assets.icons.polygon,
              onPressed: () {
                // TODO: Show relationships of the territory
              },
            ),
            const SizedBox(width: 16),
            SvgButton(
              svgImage: Assets.icons.trash,
              svgActiveColor: AppColorLight.pxAlert,
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => DeleteTerritoryDialog(
                    item: widget.item,
                    onDelete: () {
                      // TODO: Implement delete territory functionality
                      Navigator.of(context).pop();
                    },
                  ),
                );
              },
            ),
          ],
        ),
        onExpansionChanged: (bool expanded) {
          setState(() {
            _isExpanded = expanded;
          });
        },
        children: widget.item.items
            .map(
              (e) => Row(
                children: [
                  SizedBox(width: offset),
                  Expanded(
                    child: CustomExpansionTile(
                      item: e,
                      level: widget.level + 1,
                      apiNameWidth: widget.apiNameWidth,
                      maxOffestValue: widget.maxOffestValue,
                    ),
                  ),
                ],
              ),
            )
            .toList(),
      );
    },
  );
}
