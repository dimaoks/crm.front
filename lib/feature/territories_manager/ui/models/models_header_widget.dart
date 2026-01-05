import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/gen/assets.gen.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/add_button.dart';
import 'package:platform_admin/common/ui/platform_icon_button.dart';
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
  Widget build(BuildContext context) => switch (state) {
    LoadedTerritoriesManagerState(:final selectedTerritory) when selectedTerritory != null => _LoadedHeader(
      modelHeaderWidth: modelHeaderWidth,
      state: state as LoadedTerritoriesManagerState,
      selectedTerritory: selectedTerritory,
      onCollapseAllPressed: onCollapseAllPressed,
      onExpandAllPressed: onExpandAllPressed,
    ),
    LoadedTerritoriesManagerState() => const _EmptyHeader(searchEnable: true),
    _ => const _EmptyHeader(searchEnable: false),
  };
}

// Header when a territory is selected
class _LoadedHeader extends StatelessWidget {
  const _LoadedHeader({
    required this.modelHeaderWidth,
    required this.state,
    required this.selectedTerritory,
    required this.onCollapseAllPressed,
    required this.onExpandAllPressed,
  });

  final double modelHeaderWidth;
  final LoadedTerritoriesManagerState state;
  final dynamic selectedTerritory;
  final VoidCallback onCollapseAllPressed;
  final VoidCallback onExpandAllPressed;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      SizedBox(
        width: modelHeaderWidth,
        child: _ModelsSection(
          modelHeaderWidth: modelHeaderWidth,
          isTerritoryModelsSearchActive: state.isTerritoryModelsSearchActive,
        ),
      ),
      Expanded(
        child: _TerritorySection(
          modelHeaderWidth: modelHeaderWidth,
          selectedTerritory: selectedTerritory,
          isTerritoriesSearchActive: state.isTerritoriesSearchActive,
          onCollapseAllPressed: onCollapseAllPressed,
          onExpandAllPressed: onExpandAllPressed,
        ),
      ),
    ],
  );
}

// Models section (left side)
class _ModelsSection extends StatelessWidget {
  const _ModelsSection({required this.modelHeaderWidth, required this.isTerritoryModelsSearchActive});

  final double modelHeaderWidth;
  final bool isTerritoryModelsSearchActive;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      if (!isTerritoryModelsSearchActive) ...[
        Flexible(
          flex: 0,
          fit: FlexFit.loose,
          child: Text(
            L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_MODELS'),
            style: AppTypography.pxH1.copyWith(color: AppColorLight.gray2),
          ),
        ),
        SizedBox(width: modelHeaderWidth * 0.2),
      ],
      Expanded(
        child: Padding(
          padding: const EdgeInsets.only(right: 16, left: 8),
          child: _TerritoryModelsSearch(isSearchActive: isTerritoryModelsSearchActive),
        ),
      ),
    ],
  );
}

// Territory section (right side)
class _TerritorySection extends StatelessWidget {
  const _TerritorySection({
    required this.modelHeaderWidth,
    required this.selectedTerritory,
    required this.isTerritoriesSearchActive,
    required this.onCollapseAllPressed,
    required this.onExpandAllPressed,
  });

  final double modelHeaderWidth;
  final dynamic selectedTerritory;
  final bool isTerritoriesSearchActive;
  final VoidCallback onCollapseAllPressed;
  final VoidCallback onExpandAllPressed;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.only(left: 16),
    child: Row(
      children: [
        Expanded(
          child: Text(selectedTerritory.name, style: AppTypography.pxH1.copyWith(color: AppColorLight.gray2)),
        ),
        if (!isTerritoriesSearchActive)
          _TerritoryActions(onCollapseAllPressed: onCollapseAllPressed, onExpandAllPressed: onExpandAllPressed),
        SizedBox(
          width: isTerritoriesSearchActive ? modelHeaderWidth : 60,
          child: Padding(
            padding: const EdgeInsets.only(right: 16),
            child: _TerritoriesSearch(isSearchActive: isTerritoriesSearchActive, selectedTerritory: selectedTerritory),
          ),
        ),
      ],
    ),
  );
}

// Territory action buttons (Add, Expand, Collapse)
class _TerritoryActions extends StatelessWidget {
  const _TerritoryActions({required this.onCollapseAllPressed, required this.onExpandAllPressed});

  final VoidCallback onCollapseAllPressed;
  final VoidCallback onExpandAllPressed;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      AddButton(
        text: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_ADD_TERRITORY'),
        onPressed: () {
          // TODO: Implement add territory functionality
        },
      ),
      const SizedBox(width: 4),
      PlatformIconButton(svgImage: Assets.icons.expand, onPressed: onExpandAllPressed),
      const SizedBox(width: 4),
      PlatformIconButton(svgImage: Assets.icons.collapse, onPressed: onCollapseAllPressed),
      const SizedBox(width: 4),
    ],
  );
}

// Search widget for territory models
class _TerritoryModelsSearch extends StatelessWidget {
  const _TerritoryModelsSearch({required this.isSearchActive});

  final bool isSearchActive;

  @override
  Widget build(BuildContext context) => SearchPanelWidget(
    enable: true,
    isSearchActive: isSearchActive,
    onChanged: (value) {
      context.read<TerritoriesManagerBloc>().add(LoadTerritoryModelsEvent(reset: true, searchText: value));
    },
    onSearchActiveChanged: (value) {
      context.read<TerritoriesManagerBloc>().add(UpdateTerritoryModelsSearchActiveEvent(value: value));
    },
  );
}

// Search widget for territories
class _TerritoriesSearch extends StatelessWidget {
  const _TerritoriesSearch({required this.isSearchActive, required this.selectedTerritory});

  final bool isSearchActive;
  final dynamic selectedTerritory;

  @override
  Widget build(BuildContext context) => SearchPanelWidget(
    enable: true,
    isSearchActive: isSearchActive,
    onChanged: (value) {
      context.read<TerritoriesManagerBloc>().add(
        LoadTerritoriesEvent(reset: true, searchText: value, model: selectedTerritory, parent: null),
      );
    },
    onSearchActiveChanged: (value) {
      context.read<TerritoriesManagerBloc>().add(UpdateTerritoriesSearchActiveEvent(value: value));
    },
  );
}

// Header when no territory is selected
class _EmptyHeader extends StatelessWidget {
  const _EmptyHeader({required this.searchEnable});

  final bool searchEnable;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      const SizedBox(width: 16),
      Expanded(
        child: Text(
          L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_MODELS'),
          style: AppTypography.pxH1.copyWith(color: AppColorLight.gray2),
        ),
      ),
      PlatformIconButton(
        svgImage: Assets.icons.search,
        onPressed: searchEnable
            ? () {
                // TODO: Implement search functionality
              }
            : null,
      ),
      const SizedBox(width: 16),
    ],
  );
}
