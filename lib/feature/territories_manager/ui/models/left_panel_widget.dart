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
import 'package:platform_admin/feature/territory_model_creator/ui/territory_model_creator_screen.dart';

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
    super.initState();
    _bloc = context.read<TerritoriesManagerBloc>();
    _initializePagingState();
  }

  @override
  Widget build(BuildContext context) => BlocListener<TerritoriesManagerBloc, TerritoriesManagerState>(
    bloc: _bloc,
    listenWhen: (previous, current) =>
        previous is LoadedTerritoriesManagerState &&
        current is LoadedTerritoriesManagerState &&
        (current.territoryModels != previous.territoryModels ||
            current.isTerritoryModelsLastPage != previous.isTerritoryModelsLastPage),
    listener: (context, state) {
      if (state is LoadedTerritoriesManagerState) {
        _updatePagingState(items: state.territoryModels, hasNextPage: !state.isTerritoryModelsLastPage);
      }
    },
    child: BlocBuilder<TerritoriesManagerBloc, TerritoriesManagerState>(
      bloc: _bloc,
      builder: (context, state) => switch (state) {
        LoadingTerritoriesManagerState() => const _TerritoryModelsProgressWidget(),
        ErrorTerritoriesManagerState() => const SizedBox.shrink(),
        LoadedTerritoriesManagerState() => _LoadedContent(bloc: _bloc, state: state, pagingState: _pagingState),
      },
    ),
  );

  void _initializePagingState() {
    final state = _bloc.state;
    if (state is LoadedTerritoriesManagerState) {
      _updatePagingState(items: state.territoryModels, hasNextPage: !state.isTerritoryModelsLastPage);
    } else {
      _updatePagingState(items: [], hasNextPage: true);
    }
  }

  void _updatePagingState({required List<TerritoryModel> items, required bool hasNextPage}) {
    final pages = items.map((item) => [item]).toList();
    final keys = items.map((e) => e.apiName).toList();

    setState(() {
      _pagingState = PagingState<String, TerritoryModel>(keys: keys, pages: pages, hasNextPage: hasNextPage);
    });
  }
}

class _LoadedContent extends StatelessWidget {
  const _LoadedContent({required this.bloc, required this.state, required this.pagingState});

  final TerritoriesManagerBloc bloc;
  final LoadedTerritoriesManagerState state;
  final PagingState<String, TerritoryModel> pagingState;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.only(top: 8, bottom: 0, left: 8, right: 0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            AddButton(
              text: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_CREATE_NEW_MODEL'),
              onPressed: () => TerritoryModelCreatorScreen.show(context: context),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Expanded(
          child: _TerritoryList(bloc: bloc, state: state, pagingState: pagingState),
        ),
      ],
    ),
  );
}

class _TerritoryList extends StatelessWidget {
  const _TerritoryList({required this.bloc, required this.state, required this.pagingState});

  final TerritoriesManagerBloc bloc;
  final LoadedTerritoriesManagerState state;
  final PagingState<String, TerritoryModel> pagingState;

  @override
  Widget build(BuildContext context) => ScrollConfiguration(
    behavior: ScrollConfiguration.of(
      context,
    ).copyWith(dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse}, scrollbars: false),
    child: Scrollbar(
      thumbVisibility: true,
      child: PagedListView<String, TerritoryModel>.separated(
        primary: true,
        state: pagingState,
        padding: const EdgeInsets.only(right: 16),
        fetchNextPage: () {
          if (!state.isLoadingTerritoryModels) {
            bloc.add(LoadTerritoryModelsEvent(reset: false, searchText: state.territoryModelsSearchText));
          }
        },
        builderDelegate: PagedChildBuilderDelegate(
          itemBuilder: (context, item, index) => TerritoryModelWidget(
            key: ValueKey(item.apiName),
            territory: item,
            isSelected: item == state.selectedTerritory,
            onTap: () {
              bloc.add(SelectTerritoryModelEvent(model: item));
            },
          ),
          firstPageProgressIndicatorBuilder: (_) => const _TerritoryModelsProgressWidget(),
          newPageProgressIndicatorBuilder: (_) => const _TerritoryModelsProgressWidget(),
          noItemsFoundIndicatorBuilder: (_) => const _TerritoryModelsProgressWidget(),
        ),
        separatorBuilder: (context, index) => const SizedBox(height: 16),
      ),
    ),
  );
}

class _TerritoryModelsProgressWidget extends StatelessWidget {
  const _TerritoryModelsProgressWidget();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.all(16),
    child: Center(
      child: PlatformProgressIndicator(lineWidth: 3, lineLength: 4, lineCount: 8, color: AppColorLight.pxAction),
    ),
  );
}
