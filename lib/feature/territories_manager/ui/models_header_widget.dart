import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/add_button.dart';
import 'package:platform_admin/common/ui/svg_button.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_bloc.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_event.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_state.dart';
import 'package:platform_admin/feature/territories_manager/ui/search_panel_widget.dart';

class ModelsHeaderWidget extends StatelessWidget {
  const ModelsHeaderWidget({
    super.key,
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
    final searchEnable = switch (state) {
      LoadedTerritoriesManagerState() => true,
      _ => false,
    };

    final selectedTerritory = switch (state) {
      LoadedTerritoriesManagerState(:final selectedTerritory) => selectedTerritory,
      _ => null,
    };

    final isTerritoryModelsSearchActive = switch (state) {
      LoadedTerritoriesManagerState(:final isTerritoryModelsSearchActive) => isTerritoryModelsSearchActive,
      _ => false,
    };

    final isTerritoriesSearchActive = switch (state) {
      LoadedTerritoriesManagerState(:final isTerritoriesSearchActive) => isTerritoriesSearchActive,
      _ => false,
    };

    return Row(
      children: [
        if (selectedTerritory != null) ...[
          SizedBox(
            width: modelHeaderWidth,
            child: Row(
              children: [
                if (!isTerritoryModelsSearchActive) ...[
                  Expanded(
                    flex: 0,
                    child: Text(
                      L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_MODELS'),
                      style: AppTypography.pxH1.copyWith(color: AppColorLight.gray2),
                    ),
                  ),
                  SizedBox(width: modelHeaderWidth * 0.2),
                ],
                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16, left: 8),
                    child: SearchPanelWidget(
                      enable: searchEnable,
                      isSearchActive: isTerritoryModelsSearchActive,
                      onChanged: (value) => context.read<TerritoriesManagerBloc>().add(
                        LoadTerritoryModelsEvent(reset: true, searchText: value),
                      ),
                      onSearchActiveChanged: (value) {
                        context.read<TerritoriesManagerBloc>().add(
                          UpdateTerritoryModelsSearchActiveEvent(value: value),
                        );
                      },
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
                  if (!isTerritoriesSearchActive) ...[
                    AddButton(
                      text: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_ADD_TERRITORY'),
                      onPressed: () {
                        // TODO: Implement add territory functionality
                      },
                    ),
                    const SizedBox(width: 4),
                    SvgButton(svgImage: Assets.icons.expand, onPressed: onExpandAllPressed),
                    const SizedBox(width: 4),
                    SvgButton(svgImage: Assets.icons.collapse, onPressed: onCollapseAllPressed),
                    const SizedBox(width: 4),
                  ],
                  SizedBox(
                    width: isTerritoriesSearchActive ? modelHeaderWidth : 60,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: SearchPanelWidget(
                        enable: searchEnable,
                        isSearchActive: isTerritoriesSearchActive,
                        onChanged: (value) => context.read<TerritoriesManagerBloc>().add(
                          LoadTerritoriesEvent(reset: true, searchText: value, model: selectedTerritory, parent: null),
                        ),
                        onSearchActiveChanged: (value) {
                          context.read<TerritoriesManagerBloc>().add(UpdateTerritoriesSearchActiveEvent(value: value));
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ] else ...[
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_MODELS'),
              style: AppTypography.pxH1.copyWith(color: AppColorLight.gray2),
            ),
          ),
          SvgButton(
            svgImage: Assets.icons.search,
            onPressed: searchEnable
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
