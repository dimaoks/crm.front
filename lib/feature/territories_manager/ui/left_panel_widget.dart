import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/ui/add_button.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_bloc.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_event.dart';
import 'package:platform_admin/feature/territories_manager/ui/territory_model_widget.dart';

class LeftPanelWidget extends StatelessWidget {
  const LeftPanelWidget({super.key, required this.items, required this.selectedItem});

  final List<TerritoryModel> items;
  final TerritoryModel? selectedItem;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.only(top: 8, bottom: 0, left: 8, right: 0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            AddButton(
              text: 'Create a model',
              onPressed: () {
                // TODO: Implement add territory functionality
              },
            ),
          ],
        ),
        const SizedBox(height: 16),
        Flexible(
          child: ScrollConfiguration(
            behavior: ScrollConfiguration.of(
              context,
            ).copyWith(dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse}, scrollbars: false),
            child: Scrollbar(
              thumbVisibility: true,
              child: ListView.separated(
                primary: true,
                padding: const EdgeInsets.only(right: 16),
                itemBuilder: (context, index) => TerritoryModelWidget(
                  key: ValueKey(items[index].apiName),
                  territory: items[index],
                  isSelected: items[index] == selectedItem,
                  onTap: () {
                    context.read<TerritoriesManagerBloc>().add(SelectTerritoryModelEvent(model: items[index]));
                  },
                ),
                separatorBuilder: (context, index) => const SizedBox(height: 16),
                itemCount: items.length,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
