import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/svg_button.dart';
import 'package:platform_admin/domain/model/territories/territory_list_item_model.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_bloc.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_event.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_state.dart';
import 'package:platform_admin/feature/territories_manager/ui/delete_territory_dialog.dart';

class TerritoriesWidget extends StatefulWidget {
  final ExpandAllController expandAllController;

  const TerritoriesWidget({super.key, required this.expandAllController});

  @override
  State<TerritoriesWidget> createState() => _TerritoriesWidgetState();
}

class _TerritoriesWidgetState extends State<TerritoriesWidget> {
  late final TerritoriesManagerBloc _bloc;

  @override
  void initState() {
    _bloc = context.read<TerritoriesManagerBloc>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) => BlocProvider.value(
    value: _bloc,
    child: BlocBuilder<TerritoriesManagerBloc, TerritoriesManagerState>(
      builder: (context, state) => switch (state) {
        LoadingTerritoriesManagerState() => const SizedBox.shrink(),
        ErrorTerritoriesManagerState() => const SizedBox.shrink(),
        LoadedTerritoriesManagerState(:final selectedTerritory) => LayoutBuilder(
          builder: (context, constraints) {
            final apiNameWidth = constraints.maxWidth * 0.2;
            final maxOffestValue = constraints.maxWidth * 0.5;
            final record = state.getTerritoriesRecord();
            final status = record.$1;
            final items = record.$2;
            final showActionItem = status != LoadingState.loaded;
            final itemsCount = items.length + (showActionItem ? 1 : 0);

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
                        itemCount: itemsCount,
                        separatorBuilder: (context, index) => Container(height: 4, color: AppColorLight.gray5),
                        itemBuilder: (context, index) {
                          if (index == itemsCount - 1 && showActionItem) {
                            return _LoadMode(
                              state: status,
                              showDivider: false,
                              onTap: () {
                                _bloc.add(LoadTerritoriesEvent(model: selectedTerritory!, parent: null));
                              },
                            );
                          }

                          return CustomExpansionTile(
                            key: ValueKey(items[index].id),
                            item: items[index],
                            level: 0,
                            apiNameWidth: apiNameWidth,
                            maxOffestValue: maxOffestValue,
                            expandAllController: widget.expandAllController,
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      },
    ),
  );
}

class _LoadMode extends StatelessWidget {
  const _LoadMode({required this.state, required this.showDivider, required this.onTap});

  final LoadingState state;
  final bool showDivider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      if (showDivider) ...[const Divider(height: 1, color: AppColorLight.gray3)],
      Material(
        color: AppColorLight.foregroundWhite,
        child: InkWell(
          onTap: state == LoadingState.idle ? () => onTap() : null,
          child: Container(
            alignment: Alignment.center,
            height: 48,
            child: Text(
              state == LoadingState.idle
                  ? 'Load more territories'
                  : state == LoadingState.loadingFirstPage || state == LoadingState.loadingNextPage
                  ? 'Loading...'
                  : 'All territories loaded',
              style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.pxAction),
            ),
          ),
        ),
      ),
    ],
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
    required this.expandAllController,
  });

  final TerritoryListItemModel item;
  final double apiNameWidth;
  final double maxOffestValue;
  final int level;
  final ExpandAllController expandAllController;

  @override
  State<CustomExpansionTile> createState() => _CustomExpansionTileState();
}

class _CustomExpansionTileState extends State<CustomExpansionTile> with AutomaticKeepAliveClientMixin {
  late final TerritoriesManagerBloc _bloc;

  bool _isExpanded = false;
  final _controller = ExpansibleController();

  int _lastAppliedRevision = -1;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    _bloc = context.read<TerritoriesManagerBloc>();

    super.initState();
    widget.expandAllController.addListener(_onExpandAllCommand);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _applyExpandAllIfNeeded(force: true);
    });
  }

  @override
  void didUpdateWidget(covariant CustomExpansionTile oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.expandAllController != widget.expandAllController) {
      oldWidget.expandAllController.removeListener(_onExpandAllCommand);
      widget.expandAllController.addListener(_onExpandAllCommand);
      _lastAppliedRevision = -1;
    }
  }

  @override
  void dispose() {
    widget.expandAllController.removeListener(_onExpandAllCommand);
    super.dispose();
  }

  void _onExpandAllCommand() => _applyExpandAllIfNeeded();

  void _applyExpandAllIfNeeded({bool force = false}) {
    if (!widget.item.hasChild) return;

    final rev = widget.expandAllController.revision;
    if (!force && rev == _lastAppliedRevision) return;
    _lastAppliedRevision = rev;

    final shouldExpand = widget.expandAllController.isExpanded;

    if (shouldExpand && !_isExpanded) {
      _controller.expand();
      setState(() => _isExpanded = true);
    } else if (!shouldExpand && _isExpanded) {
      _controller.collapse();
      setState(() => _isExpanded = false);
    }
  }

  @override
  Widget build(BuildContext context) => BlocProvider.value(
    value: _bloc,
    child: BlocBuilder<TerritoriesManagerBloc, TerritoriesManagerState>(
      builder: (context, state) => switch (state) {
        LoadingTerritoriesManagerState() => const SizedBox.shrink(),
        ErrorTerritoriesManagerState() => const SizedBox.shrink(),
        LoadedTerritoriesManagerState(:final selectedTerritory) => LayoutBuilder(
          builder: (context, constraints) {
            super.build(context);

            final childRecord = state.getTerritoriesRecord(parent: widget.item);
            final status = childRecord.$1;
            final childItems = childRecord.$2;
            final showActionItem = widget.item.hasChild && status != LoadingState.loaded;
            final childCount = childItems.length + (showActionItem ? 1 : 0);
            final offset = min(widget.maxOffestValue, (widget.level + 1) * 32.0);

            return ExpansionTile(
              key: ValueKey(widget.item.id),
              controller: _controller,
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
                  widget.expandAllController.reset();
                });
              },
              children: [
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: childCount,
                  itemBuilder: (context, index) {
                    if (index == childCount - 1 && showActionItem) {
                      return _LoadMode(
                        state: status,
                        showDivider: true,
                        onTap: () {
                          _bloc.add(LoadTerritoriesEvent(model: selectedTerritory!, parent: widget.item));
                        },
                      );
                    }

                    return Row(
                      children: [
                        SizedBox(width: offset),
                        Expanded(
                          child: CustomExpansionTile(
                            item: childItems[index],
                            level: widget.level + 1,
                            apiNameWidth: widget.apiNameWidth,
                            maxOffestValue: widget.maxOffestValue,
                            expandAllController: widget.expandAllController,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            );
          },
        ),
      },
    ),
  );
}

class ExpandAllController extends ChangeNotifier {
  bool _isExpanded = false;
  bool _force = false;
  int _revision = 0;

  bool get isExpanded => _isExpanded;

  int get revision => _revision;

  void expandAll() {
    if (_force) {
      _force = false;
    } else if (_isExpanded) {
      return;
    }

    _isExpanded = true;
    _revision++;
    notifyListeners();
  }

  void collapseAll() {
    if (_force) {
      _force = false;
    } else if (!_isExpanded) {
      return;
    }

    _isExpanded = false;
    _revision++;
    notifyListeners();
  }

  void reset() {
    _force = true;
  }
}
