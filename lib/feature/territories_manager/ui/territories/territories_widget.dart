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
                TerritoriesHeaderWidget(
                  apiNameWidth: apiNameWidth - 16,
                  actionsWidth: 220,
                  sortOrder: state.sortOrder,
                  sortField: state.sortField,
                ),
                Container(height: 4, color: AppColorLight.gray5),
                if (state.isLoadingTerritories || record.$2.isEmpty && record.$1 != LoadingState.loaded) ...[
                  const Expanded(
                    child: Center(
                      child: PlatformProgressIndicator(
                        lineWidth: 3,
                        lineLength: 10,
                        lineCount: 10,
                        color: AppColorLight.pxAction,
                      ),
                    ),
                  ),
                ] else ...[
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
                              return LoadModeWidget(
                                state: status,
                                showDivider: false,
                                onTap: () {
                                  _bloc.add(
                                    LoadTerritoriesEvent(model: selectedTerritory!, parent: null, reset: false),
                                  );
                                },
                              );
                            }

                            return CustomExpansionTileWidget(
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
              ],
            );
          },
        ),
      },
    ),
  );
}
