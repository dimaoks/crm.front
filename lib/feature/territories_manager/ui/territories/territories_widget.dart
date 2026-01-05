import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/ui/platform_progress_indicator.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_bloc.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_event.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_state.dart';
import 'package:platform_admin/feature/territories_manager/ui/territories/custom_expansion_tile_widget.dart';
import 'package:platform_admin/feature/territories_manager/ui/territories/expand_all_controller.dart';
import 'package:platform_admin/feature/territories_manager/ui/territories/load_mode_widget.dart';
import 'package:platform_admin/feature/territories_manager/ui/territories/territories_header_widget.dart';

class TerritoriesWidget extends StatefulWidget {
  const TerritoriesWidget({super.key, required this.expandAllController});

  final ExpandAllController expandAllController;

  @override
  State<TerritoriesWidget> createState() => _TerritoriesWidgetState();
}

class _TerritoriesWidgetState extends State<TerritoriesWidget> {
  late final TerritoriesManagerBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = context.read<TerritoriesManagerBloc>();
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<TerritoriesManagerBloc, TerritoriesManagerState>(
    bloc: _bloc,
    builder: (context, state) => switch (state) {
      LoadingTerritoriesManagerState() || ErrorTerritoriesManagerState() => const SizedBox.shrink(),
      LoadedTerritoriesManagerState() => _LoadedContent(
        bloc: _bloc,
        state: state,
        expandAllController: widget.expandAllController,
      ),
    },
  );
}

// Main content when territories are loaded
class _LoadedContent extends StatelessWidget {
  const _LoadedContent({required this.bloc, required this.state, required this.expandAllController});

  static const _apiNameWidthRatio = 0.2;
  static const _maxOffsetRatio = 0.5;
  static const _actionsWidth = 220.0;

  final TerritoriesManagerBloc bloc;
  final LoadedTerritoriesManagerState state;
  final ExpandAllController expandAllController;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final apiNameWidth = constraints.maxWidth * _apiNameWidthRatio;
      final maxOffsetValue = constraints.maxWidth * _maxOffsetRatio;

      return _ContentColumn(
        bloc: bloc,
        state: state,
        apiNameWidth: apiNameWidth,
        maxOffsetValue: maxOffsetValue,
        expandAllController: expandAllController,
      );
    },
  );
}

// Main column structure
class _ContentColumn extends StatelessWidget {
  const _ContentColumn({
    required this.bloc,
    required this.state,
    required this.apiNameWidth,
    required this.maxOffsetValue,
    required this.expandAllController,
  });

  final TerritoriesManagerBloc bloc;
  final LoadedTerritoriesManagerState state;
  final double apiNameWidth;
  final double maxOffsetValue;
  final ExpandAllController expandAllController;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      TerritoriesHeaderWidget(
        apiNameWidth: apiNameWidth - 16,
        actionsWidth: _LoadedContent._actionsWidth,
        sortOrder: state.sortOrder,
        sortField: state.sortField,
      ),
      const _Divider(),
      Expanded(
        child: _ContentArea(
          bloc: bloc,
          state: state,
          apiNameWidth: apiNameWidth,
          maxOffsetValue: maxOffsetValue,
          expandAllController: expandAllController,
        ),
      ),
    ],
  );
}

// Content area (loading indicator or list)
class _ContentArea extends StatelessWidget {
  const _ContentArea({
    required this.bloc,
    required this.state,
    required this.apiNameWidth,
    required this.maxOffsetValue,
    required this.expandAllController,
  });

  final TerritoriesManagerBloc bloc;
  final LoadedTerritoriesManagerState state;
  final double apiNameWidth;
  final double maxOffsetValue;
  final ExpandAllController expandAllController;

  bool get _shouldShowLoading {
    final record = state.getTerritoriesRecord();
    return state.isLoadingTerritories || (record.$2.isEmpty && record.$1 != LoadingState.loaded);
  }

  @override
  Widget build(BuildContext context) {
    if (_shouldShowLoading) {
      return const _LoadingIndicator();
    }

    return _TerritoriesList(
      bloc: bloc,
      state: state,
      apiNameWidth: apiNameWidth,
      maxOffsetValue: maxOffsetValue,
      expandAllController: expandAllController,
    );
  }
}

// Loading indicator
class _LoadingIndicator extends StatelessWidget {
  const _LoadingIndicator();

  @override
  Widget build(BuildContext context) => const Center(
    child: PlatformProgressIndicator(lineWidth: 3, lineLength: 10, lineCount: 10, color: AppColorLight.pxAction),
  );
}

// Territories list
class _TerritoriesList extends StatelessWidget {
  const _TerritoriesList({
    required this.bloc,
    required this.state,
    required this.apiNameWidth,
    required this.maxOffsetValue,
    required this.expandAllController,
  });

  final TerritoriesManagerBloc bloc;
  final LoadedTerritoriesManagerState state;
  final double apiNameWidth;
  final double maxOffsetValue;
  final ExpandAllController expandAllController;

  @override
  Widget build(BuildContext context) {
    final record = state.getTerritoriesRecord();
    final status = record.$1;
    final items = record.$2;
    final showActionItem = status != LoadingState.loaded;
    final itemsCount = items.length + (showActionItem ? 1 : 0);

    return ScrollConfiguration(
      behavior: ScrollConfiguration.of(
        context,
      ).copyWith(dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse}, scrollbars: false),
      child: Scrollbar(
        thumbVisibility: true,
        child: ListView.separated(
          padding: const EdgeInsets.only(right: 16),
          itemCount: itemsCount,
          separatorBuilder: (_, _) => const _Divider(),
          itemBuilder: (context, index) => _buildItem(context, index, itemsCount, showActionItem, status, items),
        ),
      ),
    );
  }

  Widget _buildItem(
    BuildContext context,
    int index,
    int itemsCount,
    bool showActionItem,
    LoadingState status,
    List items,
  ) {
    // Show load more button at the end
    if (index == itemsCount - 1 && showActionItem) {
      return LoadModeWidget(state: status, showDivider: false, onTap: () => _handleLoadMore(), offset: 46);
    }

    // Show territory item
    return CustomExpansionTileWidget(
      key: ValueKey(items[index].id),
      item: items[index],
      level: 0,
      apiNameWidth: apiNameWidth,
      maxOffestValue: maxOffsetValue,
      expandAllController: expandAllController,
    );
  }

  void _handleLoadMore() {
    bloc.add(LoadTerritoriesEvent(model: state.selectedTerritory!, parent: null, reset: false));
  }
}

// Horizontal divider
class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) => Container(height: 4, color: AppColorLight.gray5);
}
