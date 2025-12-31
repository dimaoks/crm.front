import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/ui/platform_progress_indicator.dart';
import 'package:platform_admin/common/ui/platform_scaffold.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_bloc.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_state.dart';
import 'package:platform_admin/feature/territories_manager/ui/models/empty_models_widget.dart';
import 'package:platform_admin/feature/territories_manager/ui/models/left_panel_widget.dart';
import 'package:platform_admin/feature/territories_manager/ui/models/models_header_widget.dart';
import 'package:platform_admin/feature/territories_manager/ui/territories/empty_territories_widget.dart';
import 'package:platform_admin/feature/territories_manager/ui/territories/expand_all_controller.dart';
import 'package:platform_admin/feature/territories_manager/ui/territories/territories_widget.dart';
import 'package:platform_admin/feature/territory_model_creator/ui/territory_model_creator_screen.dart';

class TerritoriesManagerScreen extends StatefulWidget {
  const TerritoriesManagerScreen({super.key});

  @override
  State<TerritoriesManagerScreen> createState() => _TerritoriesManagerScreenState();
}

class _TerritoriesManagerScreenState extends State<TerritoriesManagerScreen> {
  final _expandAllController = ExpandAllController();

  @override
  void dispose() {
    _expandAllController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<TerritoriesManagerBloc, TerritoriesManagerState>(
    builder: (context, state) => PlatformScaffold(
      body: _ScreenLayout(state: state, expandAllController: _expandAllController),
    ),
  );
}

// Main layout with responsive columns
class _ScreenLayout extends StatelessWidget {
  const _ScreenLayout({required this.state, required this.expandAllController});

  static const double _minLeftColumnWidth = 300;
  static const double _leftColumnWidthRatio = 0.25;

  final TerritoriesManagerState state;
  final ExpandAllController expandAllController;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final leftColumnWidth = max(constraints.maxWidth * _leftColumnWidthRatio, _minLeftColumnWidth);

      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.max,
          spacing: 8,
          children: [
            ModelsHeaderWidget(
              modelHeaderWidth: leftColumnWidth,
              state: state,
              onCollapseAllPressed: expandAllController.collapseAll,
              onExpandAllPressed: expandAllController.expandAll,
            ),
            Expanded(
              child: _ContentRow(
                state: state,
                leftColumnWidth: leftColumnWidth,
                expandAllController: expandAllController,
              ),
            ),
          ],
        ),
      );
    },
  );
}

// Content row with left panel and main area
class _ContentRow extends StatelessWidget {
  const _ContentRow({required this.state, required this.leftColumnWidth, required this.expandAllController});

  final TerritoriesManagerState state;
  final double leftColumnWidth;
  final ExpandAllController expandAllController;

  bool get _shouldShowLeftPanel {
    if (state is! LoadedTerritoriesManagerState) return false;
    final loadedState = state as LoadedTerritoriesManagerState;
    return loadedState.territoryModels.isNotEmpty || loadedState.territoryModelsSearchText != null;
  }

  @override
  Widget build(BuildContext context) => Row(
    children: [
      if (_shouldShowLeftPanel)
        Container(margin: const EdgeInsets.only(right: 4), width: leftColumnWidth, child: const LeftPanelWidget()),
      Expanded(
        child: _MainContentArea(state: state, expandAllController: expandAllController),
      ),
    ],
  );
}

// Main content area with rounded container
class _MainContentArea extends StatelessWidget {
  const _MainContentArea({required this.state, required this.expandAllController});

  final TerritoriesManagerState state;
  final ExpandAllController expandAllController;

  @override
  Widget build(BuildContext context) => Container(
    clipBehavior: Clip.hardEdge,
    decoration: BoxDecoration(color: AppColorLight.pxShadedBackground, borderRadius: BorderRadius.circular(4)),
    child: switch (state) {
      LoadingTerritoriesManagerState() => const _LoadingIndicator(),
      LoadedTerritoriesManagerState() => _LoadedStateContent(
        state: state as LoadedTerritoriesManagerState,
        expandAllController: expandAllController,
      ),
      ErrorTerritoriesManagerState(:final message) => _ErrorDisplay(message: message),
    },
  );
}

// Loading indicator
class _LoadingIndicator extends StatelessWidget {
  const _LoadingIndicator();

  @override
  Widget build(BuildContext context) => const Center(
    child: PlatformProgressIndicator(lineWidth: 3, lineLength: 10, lineCount: 10, color: AppColorLight.pxAction),
  );
}

// Loaded state content handler
class _LoadedStateContent extends StatelessWidget {
  const _LoadedStateContent({required this.state, required this.expandAllController});

  final LoadedTerritoriesManagerState state;
  final ExpandAllController expandAllController;

  bool get _hasNoModels => state.territoryModels.isEmpty && state.territoryModelsSearchText == null;

  bool get _hasNoTerritories {
    final record = state.getTerritoriesRecord();
    return record.$2.isEmpty && record.$1 == LoadingState.loaded;
  }

  @override
  Widget build(BuildContext context) {
    if (_hasNoModels) {
      return const _EmptyModelsView();
    }

    if (_hasNoTerritories) {
      return const _EmptyTerritoriesView();
    }

    return TerritoriesWidget(expandAllController: expandAllController);
  }
}

// Empty models view
class _EmptyModelsView extends StatelessWidget {
  const _EmptyModelsView();

  @override
  Widget build(BuildContext context) => Center(
    child: EmptyModelsWidget(onButtonPressed: () => TerritoryModelCreatorScreen.show(context: context)),
  );
}

// Empty territories view
class _EmptyTerritoriesView extends StatelessWidget {
  const _EmptyTerritoriesView();

  @override
  Widget build(BuildContext context) => Center(
    child: EmptyTerritoriesWidget(
      onButtonPressed: () {
        // TODO: open UI for create new territory
      },
    ),
  );
}

// Error display
class _ErrorDisplay extends StatelessWidget {
  const _ErrorDisplay({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Center(child: Text(message));
}
