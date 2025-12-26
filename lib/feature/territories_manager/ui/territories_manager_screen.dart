import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/add_button.dart';
import 'package:platform_admin/common/ui/platform_progress_indicator.dart';
import 'package:platform_admin/common/ui/platform_scaffold.dart';
import 'package:platform_admin/common/ui/svg_button.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_bloc.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_event.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_state.dart';
import 'package:platform_admin/feature/territories_manager/ui/empty_models_widget.dart';
import 'package:platform_admin/feature/territories_manager/ui/empty_territories_widget.dart';
import 'package:platform_admin/feature/territories_manager/ui/left_panel_widget.dart';
import 'package:platform_admin/feature/territories_manager/ui/search_panel_widget.dart';
import 'package:platform_admin/feature/territories_manager/ui/territories_widget.dart';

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
      body: LayoutBuilder(
        builder: (context, constraints) {
          final leftColumnWidth = max<double>(constraints.maxWidth * 0.25, 300);

          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.max,
              spacing: 8,
              children: [
                _ModelsHeader(
                  modelHeaderWidth: leftColumnWidth,
                  state: state,
                  onCollapseAllPressed: () {
                    _expandAllController.collapseAll();
                  },
                  onExpandAllPressed: () {
                    _expandAllController.expandAll();
                  },
                ),
                Expanded(
                  child: Row(
                    children: [
                      switch (state) {
                        LoadingTerritoriesManagerState _ => const SizedBox.shrink(),
                        ErrorTerritoriesManagerState _ => const SizedBox.shrink(),
                        LoadedTerritoriesManagerState(:final territoryModels, :final searchText) =>
                          (territoryModels.isEmpty && searchText == null)
                              ? const SizedBox.shrink()
                              : Container(
                                  margin: const EdgeInsets.only(right: 4),
                                  width: leftColumnWidth,
                                  child: const LeftPanelWidget(),
                                ),
                      },
                      Expanded(
                        child: Container(
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(
                            color: AppColorLight.pxShadedBackground,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: switch (state) {
                            LoadingTerritoriesManagerState() => const Center(
                              child: PlatformProgressIndicator(
                                lineWidth: 3,
                                lineLength: 10,
                                lineCount: 10,
                                color: AppColorLight.pxAction,
                              ),
                            ),
                            LoadedTerritoriesManagerState(
                              :final territoryModels,
                              :final selectedTerritory,
                              :final selectedTerritories,
                              :final selectedTerritoryModelLoadingState,
                              :final searchText,
                            ) =>
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  if (territoryModels.isEmpty && searchText == null) ...[
                                    EmptyModelsWidget(
                                      onButtonPressed: () {
                                        // TODO: open UI for create new model
                                      },
                                    ),
                                  ] else ...[
                                    if (selectedTerritoryModelLoadingState == LoadingState.loading) ...[
                                      const Center(
                                        child: PlatformProgressIndicator(
                                          lineWidth: 3,
                                          lineLength: 10,
                                          lineCount: 10,
                                          color: AppColorLight.pxAction,
                                        ),
                                      ),
                                    ] else if (selectedTerritories.isEmpty) ...[
                                      EmptyTerritoriesWidget(
                                        onButtonPressed: () {
                                          // TODO: open UI for create new territory
                                        },
                                      ),
                                    ] else ...[
                                      Expanded(
                                        child: TerritoriesWidget(
                                          territory: selectedTerritory!,
                                          items: selectedTerritories,
                                          expandAllController: _expandAllController,
                                        ),
                                      ),
                                    ],
                                  ],
                                ],
                              ),
                            ErrorTerritoriesManagerState(:final message) => Center(child: Text(message)),
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ),
  );
}

class _ModelsHeader extends StatelessWidget {
  const _ModelsHeader({
    required this.modelHeaderWidth,
    required this.state,
    required this.onCollapseAllPressed,
    required this.onExpandAllPressed,
  });

  final double modelHeaderWidth;
  final TerritoriesManagerState state;
  final VoidCallback onCollapseAllPressed;
  final VoidCallback onExpandAllPressed;

  @override
  Widget build(BuildContext context) {
    final searchActive = switch (state) {
      LoadedTerritoriesManagerState(:final territoryModels) => territoryModels.isNotEmpty,
      _ => false,
    };

    final selectedTerritory = switch (state) {
      LoadedTerritoriesManagerState(:final selectedTerritory) => selectedTerritory,
      _ => null,
    };

    return Row(
      children: [
        if (selectedTerritory != null) ...[
          SizedBox(
            width: modelHeaderWidth,
            child: Row(
              children: [
                Expanded(
                  flex: 0,
                  child: Text('Models', style: AppTypography.pxH1.copyWith(color: AppColorLight.gray2)),
                ),
                SizedBox(width: modelHeaderWidth * 0.2),
                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: SearchPanelWidget(
                      searchActive: searchActive,
                      onChanged: (value) => context.read<TerritoriesManagerBloc>().add(
                        LoadTerritoryModelsEvent(reset: true, searchText: value),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.only(left: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Text(selectedTerritory.name, style: AppTypography.pxH1.copyWith(color: AppColorLight.gray2)),
                  ),
                  AddButton(
                    text: 'Add territory',
                    onPressed: () {
                      // TODO: Implement add territory functionality
                    },
                  ),
                  const SizedBox(width: 4),
                  SvgButton(svgImage: Assets.icons.expand, onPressed: onExpandAllPressed),
                  const SizedBox(width: 4),
                  SvgButton(svgImage: Assets.icons.collapse, onPressed: onCollapseAllPressed),
                  const SizedBox(width: 4),
                  SvgButton(
                    svgImage: Assets.icons.search,
                    onPressed: () {
                      // TODO: Implement search functionality
                    },
                  ),
                ],
              ),
            ),
          ),
        ] else ...[
          const SizedBox(width: 16),
          Expanded(
            child: Text('Models', style: AppTypography.pxH1.copyWith(color: AppColorLight.gray2)),
          ),
          SvgButton(
            svgImage: Assets.icons.search,
            onPressed: searchActive
                ? () {
                    // TODO: Implement search functionality
                  }
                : null,
          ),
          const SizedBox(width: 16),
        ],
      ],
    );
  }
}
