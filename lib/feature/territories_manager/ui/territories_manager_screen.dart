import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/ui/platform_progress_indicator.dart';
import 'package:platform_admin/common/ui/platform_scaffold.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_bloc.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_state.dart';
import 'package:platform_admin/feature/territories_manager/ui/empty_models_widget.dart';
import 'package:platform_admin/feature/territories_manager/ui/empty_territories_widget.dart';
import 'package:platform_admin/feature/territories_manager/ui/expand_all_controller.dart';
import 'package:platform_admin/feature/territories_manager/ui/left_panel_widget.dart';
import 'package:platform_admin/feature/territories_manager/ui/models_header_widget.dart';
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
                ModelsHeaderWidget(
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
                        LoadedTerritoriesManagerState(:final territoryModels, :final territoryModelsSearchText) =>
                          (territoryModels.isEmpty && territoryModelsSearchText == null)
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
                            LoadedTerritoriesManagerState(:final territoryModels, :final territoryModelsSearchText) =>
                              (() {
                                final record = state.getTerritoriesRecord();
                                return Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    if (territoryModels.isEmpty && territoryModelsSearchText == null) ...[
                                      EmptyModelsWidget(
                                        onButtonPressed: () {
                                          // TODO: open UI for create new model
                                        },
                                      ),
                                    ] else ...[
                                      if (record.$2.isEmpty && record.$1 != LoadingState.loaded) ...[
                                        const Center(
                                          child: PlatformProgressIndicator(
                                            lineWidth: 3,
                                            lineLength: 10,
                                            lineCount: 10,
                                            color: AppColorLight.pxAction,
                                          ),
                                        ),
                                      ] else if (record.$2.isEmpty && record.$1 == LoadingState.loaded) ...[
                                        EmptyTerritoriesWidget(
                                          onButtonPressed: () {
                                            // TODO: open UI for create new territory
                                          },
                                        ),
                                      ] else ...[
                                        Expanded(child: TerritoriesWidget(expandAllController: _expandAllController)),
                                      ],
                                    ],
                                  ],
                                );
                              })(),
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
