// ignore_for_file: unused_local_variable, prefer_expression_function_bodies

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/ui/add_button.dart';
import 'package:platform_admin/common/ui/platform_progress_indicator.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_bloc.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_event.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_state.dart';
import 'package:platform_admin/feature/territories_manager/ui/models/territory_model_widget.dart';

class LeftPanelWidget extends StatefulWidget {
  const LeftPanelWidget({super.key});

  @override
  State<LeftPanelWidget> createState() => _LeftPanelWidgetState();
}

class _LeftPanelWidgetState extends State<LeftPanelWidget> {
  late final TerritoriesManagerBloc _bloc;
  late PagingState<String, TerritoryModel> _pagingState;

  @override
  void initState() {
    _bloc = context.read<TerritoriesManagerBloc>();
    final items = (_bloc.state is LoadedTerritoriesManagerState)
        ? (_bloc.state as LoadedTerritoriesManagerState).territoryModels
        : <TerritoryModel>[];
    final hasNextPage = (_bloc.state is LoadedTerritoriesManagerState)
        ? !(_bloc.state as LoadedTerritoriesManagerState).isTerritoryModelsLastPage
        : true;
    _updatePagingState(items: items, hasNextPage: hasNextPage);
    super.initState();
  }

  @override
  Widget build(BuildContext context) => BlocProvider.value(
    value: _bloc,
    child: MultiBlocListener(
      listeners: [
        BlocListener<TerritoriesManagerBloc, TerritoriesManagerState>(
          listenWhen: (previous, current) {
            return (previous is LoadedTerritoriesManagerState &&
                    current is LoadedTerritoriesManagerState &&
                    (current.territoryModels != previous.territoryModels ||
                        current.isTerritoryModelsLastPage != previous.isTerritoryModelsLastPage)) ||
                (previous is LoadingTerritoriesManagerState && current is LoadedTerritoriesManagerState);
          },
          listener: (context, state) {
            if (state is LoadedTerritoriesManagerState) {
              _updatePagingState(items: state.territoryModels, hasNextPage: !state.isTerritoryModelsLastPage);
            }
          },
        ),
      ],
      child: BlocBuilder<TerritoriesManagerBloc, TerritoriesManagerState>(
        builder: (context, state) => switch (state) {
          LoadingTerritoriesManagerState() => _TerritoryModelsProgressWidget(),
          ErrorTerritoriesManagerState() => const SizedBox.shrink(),
          LoadedTerritoriesManagerState(
            :final territoryModels,
            :final selectedTerritory,
            :final territoryModelsSearchText,
            :final isLoadingTerritoryModels,
          ) =>
            Container(
              padding: const EdgeInsets.only(top: 8, bottom: 0, left: 8, right: 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      AddButton(
                        text: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_CREATE_NEW_MODEL'),
                        onPressed: () {
                          // TODO: Implement add territory functionality
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ScrollConfiguration(
                      behavior: ScrollConfiguration.of(
                        context,
                      ).copyWith(dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse}, scrollbars: false),
                      child: Scrollbar(
                        thumbVisibility: true,
                        child: PagedListView<String, TerritoryModel>.separated(
                          primary: true,
                          state: _pagingState,
                          padding: const EdgeInsets.only(right: 16),
                          fetchNextPage: () {
                            if (!isLoadingTerritoryModels) {
                              _bloc.add(LoadTerritoryModelsEvent(reset: false, searchText: territoryModelsSearchText));
                            }
                          },
                          builderDelegate: PagedChildBuilderDelegate(
                            itemBuilder: (context, item, index) {
                              return TerritoryModelWidget(
                                key: ValueKey(item.apiName),
                                territory: item,
                                isSelected: item == state.selectedTerritory,
                                onTap: () {
                                  context.read<TerritoriesManagerBloc>().add(SelectTerritoryModelEvent(model: item));
                                },
                              );
                            },
                            firstPageProgressIndicatorBuilder: (_) => _TerritoryModelsProgressWidget(),
                            newPageProgressIndicatorBuilder: (_) => _TerritoryModelsProgressWidget(),
                            noItemsFoundIndicatorBuilder: (_) => _TerritoryModelsProgressWidget(),
                          ),
                          separatorBuilder: (context, index) => const SizedBox(height: 16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        },
      ),
    ),
  );

  void _updatePagingState({required List<TerritoryModel> items, required bool hasNextPage}) {
    final List<List<TerritoryModel>> pages = [];
    for (final item in items) {
      pages.add([item]);
    }
    final List<String> keys = items.map((e) => e.apiName).toList();

    setState(() {
      _pagingState = PagingState<String, TerritoryModel>(keys: keys, pages: pages, hasNextPage: hasNextPage);
    });
  }
}

class _TerritoryModelsProgressWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: const Center(
        child: PlatformProgressIndicator(lineWidth: 3, lineLength: 4, lineCount: 8, color: AppColorLight.pxAction),
      ),
    );
  }
}
