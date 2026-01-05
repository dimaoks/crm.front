import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/platform_icon_button.dart';
import 'package:platform_admin/domain/model/territories/territory_list_item_model.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_bloc.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_event.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_state.dart';
import 'package:platform_admin/feature/territories_manager/ui/delete_territory_dialog.dart';
import 'package:platform_admin/feature/territories_manager/ui/territories/load_mode_widget.dart';

import 'expand_all_controller.dart';

class CustomExpansionTileWidget extends StatefulWidget {
  const CustomExpansionTileWidget({
    super.key,
    required this.item,
    required this.level,
    required this.apiNameWidth,
    required this.maxOffestValue,
    required this.expandAllController,
  });

  static const _animationDuration = Duration(milliseconds: 200);
  static const _offsetPerLevel = 32.0;
  static const _iconSize = 18.0;

  final TerritoryListItemModel item;
  final double apiNameWidth;
  final double maxOffestValue;
  final int level;
  final ExpandAllController expandAllController;

  @override
  State<CustomExpansionTileWidget> createState() => _CustomExpansionTileWidgetState();
}

class _CustomExpansionTileWidgetState extends State<CustomExpansionTileWidget> with AutomaticKeepAliveClientMixin {
  late final TerritoriesManagerBloc _bloc;
  late final ExpansibleController _controller;

  bool _isExpanded = false;
  int _lastAppliedRevision = -1;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _bloc = context.read<TerritoriesManagerBloc>();
    _controller = ExpansibleController();
    widget.expandAllController.addListener(_onExpandAllCommand);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _applyExpandAllIfNeeded(force: true);
      }
    });
  }

  @override
  void didUpdateWidget(covariant CustomExpansionTileWidget oldWidget) {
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

    // Check if we should expand based on current state
    if (_bloc.state case final LoadedTerritoriesManagerState state) {
      final childRecord = state.getTerritoriesRecord(parent: widget.item);
      final status = childRecord.$1;
      final childItems = childRecord.$2;
      final needExpand = widget.item.hasChild && (childItems.isNotEmpty || status == LoadingState.loadingFirstPage);

      if (!needExpand) return;
    }

    // Check revision to avoid redundant updates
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
  Widget build(BuildContext context) {
    super.build(context);

    return BlocBuilder<TerritoriesManagerBloc, TerritoriesManagerState>(
      bloc: _bloc,
      builder: (context, state) => switch (state) {
        LoadingTerritoriesManagerState() || ErrorTerritoriesManagerState() => const SizedBox.shrink(),
        LoadedTerritoriesManagerState() => _buildExpansionTile(state),
      },
    );
  }

  Widget _buildExpansionTile(LoadedTerritoriesManagerState state) {
    final childRecord = state.getTerritoriesRecord(parent: widget.item);
    final status = childRecord.$1;
    final childItems = childRecord.$2;
    final showActionItem = widget.item.hasChild && status != LoadingState.loaded;
    final childCount = childItems.length + (showActionItem ? 1 : 0);
    final offset = min(widget.maxOffestValue, (widget.level + 1) * CustomExpansionTileWidget._offsetPerLevel);

    return ExpansionTile(
      key: ValueKey(widget.item.id),
      controller: _controller,
      backgroundColor: AppColorLight.foregroundWhite,
      collapsedBackgroundColor: AppColorLight.foregroundWhite,
      controlAffinity: ListTileControlAffinity.leading,
      enabled: widget.item.hasChild,
      leading: _buildLeading(),
      shape: _buildShape(),
      collapsedShape: _buildShape(),
      tilePadding: const EdgeInsets.only(left: 16, right: 8),
      title: _TitleRow(item: widget.item, isExpanded: _isExpanded, apiNameWidth: widget.apiNameWidth),
      trailing: _ActionButtons(item: widget.item, onDeleteConfirmed: () => Navigator.of(context).pop()),
      onExpansionChanged: (expanded) => _handleExpansionChanged(expanded, state),
      children: [
        _ChildrenList(
          bloc: _bloc,
          childCount: childCount,
          childItems: childItems,
          showActionItem: showActionItem,
          status: status,
          offset: offset,
          item: widget.item,
          level: widget.level,
          apiNameWidth: widget.apiNameWidth,
          maxOffestValue: widget.maxOffestValue,
          expandAllController: widget.expandAllController,
          selectedTerritory: state.selectedTerritory!,
        ),
      ],
    );
  }

  Widget _buildLeading() {
    if (!widget.item.hasChild) {
      return const SizedBox.shrink();
    }

    return AnimatedRotation(
      turns: _isExpanded ? 0.25 : 0,
      duration: CustomExpansionTileWidget._animationDuration,
      child: Assets.icons.caretRight.svg(
        width: CustomExpansionTileWidget._iconSize,
        height: CustomExpansionTileWidget._iconSize,
      ),
    );
  }

  ShapeBorder _buildShape() => widget.level == 0
      ? const RoundedRectangleBorder(side: BorderSide.none)
      : const Border(top: BorderSide(color: AppColorLight.gray5, width: 1));

  void _handleExpansionChanged(bool expanded, LoadedTerritoriesManagerState state) {
    setState(() {
      _isExpanded = expanded;
      widget.expandAllController.reset();

      if (expanded && widget.item.hasChild) {
        final childRecord = state.getTerritoriesRecord(parent: widget.item);
        final status = childRecord.$1;
        final childItems = childRecord.$2;

        if (childItems.isEmpty && status == LoadingState.idle) {
          _bloc.add(LoadTerritoriesEvent(model: state.selectedTerritory!, parent: widget.item, reset: false));
        }
      }
    });
  }
}

// Title row with name and API name
class _TitleRow extends StatelessWidget {
  const _TitleRow({required this.item, required this.isExpanded, required this.apiNameWidth});

  final TerritoryListItemModel item;
  final bool isExpanded;
  final double apiNameWidth;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: _TerritoryName(name: item.name, isExpanded: isExpanded),
      ),
      _ApiName(apiName: item.id, width: apiNameWidth),
    ],
  );
}

// Territory name text
class _TerritoryName extends StatelessWidget {
  const _TerritoryName({required this.name, required this.isExpanded});

  final String name;
  final bool isExpanded;

  static final _expandedStyle = AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1);

  static final _collapsedStyle = AppTypography.pxBody.copyWith(color: AppColorLight.gray1);

  @override
  Widget build(BuildContext context) =>
      Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: isExpanded ? _expandedStyle : _collapsedStyle);
}

// API name text
class _ApiName extends StatelessWidget {
  const _ApiName({required this.apiName, required this.width});

  final String apiName;
  final double width;

  static final _style = AppTypography.pxBody.copyWith(color: AppColorLight.gray1);

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: Text(apiName, style: _style, maxLines: 1, overflow: TextOverflow.ellipsis),
  );
}

// Action buttons row
class _ActionButtons extends StatelessWidget {
  const _ActionButtons({required this.item, required this.onDeleteConfirmed});

  final TerritoryListItemModel item;
  final VoidCallback onDeleteConfirmed;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      PlatformIconButton(
        svgImage: Assets.icons.plus,
        onPressed: () {
          // TODO: Implement add sub-territory functionality
        },
      ),
      const SizedBox(width: 32),
      PlatformIconButton(
        svgImage: Assets.icons.info,
        onPressed: () {
          // TODO: Show info about the territory
        },
      ),
      const SizedBox(width: 16),
      PlatformIconButton(
        svgImage: Assets.icons.polygon,
        onPressed: () {
          // TODO: Show relationships of the territory
        },
      ),
      const SizedBox(width: 16),
      PlatformIconButton(
        svgImage: Assets.icons.trash,
        svgActiveColor: AppColorLight.pxAlert,
        onPressed: () => _showDeleteDialog(context),
      ),
    ],
  );

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => DeleteTerritoryDialog(item: item, onDelete: onDeleteConfirmed),
    );
  }
}

// Children list builder
class _ChildrenList extends StatelessWidget {
  const _ChildrenList({
    required this.bloc,
    required this.childCount,
    required this.childItems,
    required this.showActionItem,
    required this.status,
    required this.offset,
    required this.item,
    required this.level,
    required this.apiNameWidth,
    required this.maxOffestValue,
    required this.expandAllController,
    required this.selectedTerritory,
  });

  final TerritoriesManagerBloc bloc;
  final int childCount;
  final List childItems;
  final bool showActionItem;
  final LoadingState status;
  final double offset;
  final TerritoryListItemModel item;
  final int level;
  final double apiNameWidth;
  final double maxOffestValue;
  final ExpandAllController expandAllController;
  final dynamic selectedTerritory;

  @override
  Widget build(BuildContext context) => ListView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    itemCount: childCount,
    itemBuilder: (_, index) => _buildChild(index),
  );

  Widget _buildChild(int index) {
    // Show load more button at the end
    if (index == childCount - 1 && showActionItem) {
      return LoadModeWidget(state: status, showDivider: true, onTap: () => _handleLoadMore(), offset: offset);
    }

    // Show child territory
    return Row(
      children: [
        SizedBox(width: offset),
        Expanded(
          child: CustomExpansionTileWidget(
            item: childItems[index],
            level: level + 1,
            apiNameWidth: apiNameWidth,
            maxOffestValue: maxOffestValue,
            expandAllController: expandAllController,
          ),
        ),
      ],
    );
  }

  void _handleLoadMore() {
    bloc.add(LoadTerritoriesEvent(model: selectedTerritory, parent: item, reset: false));
  }
}
