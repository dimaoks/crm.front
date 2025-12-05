import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/ui/bool_table_header.dart';
import 'package:platform_admin/common/ui/string_table_header.dart';
import 'package:platform_admin/domain/model/sort_order.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';

class PermissionSetsHeader extends StatelessWidget {
  const PermissionSetsHeader({
    super.key,
    required this.sortOrder,
    required this.allReadSelected,
    required this.allWriteSelected,
  });

  final SortOrder sortOrder;
  final bool allReadSelected;
  final bool allWriteSelected;

  @override
  Widget build(BuildContext context) {
    final calculatedWidth = MediaQuery.of(context).size.width * 0.4 - (150 * 2) - (40 * 2);

    return DecoratedBox(
      decoration: BoxDecoration(color: AppColorLight.pxBackground, borderRadius: BorderRadius.circular(4)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Row(
          spacing: 4,
          children: [
            StringTableHeader(
              title: L10n.of('ADMIN_TOOL.PLATFORM.ROLE'),
              width: calculatedWidth,
              sortOrder: sortOrder,
              onSearchChanged: (value) =>
                  context.read<FieldCreatorBloc>().add(FieldCreatorEvent.searchPermissionSets(value)),
              onSortChanged: (order) =>
                  context.read<FieldCreatorBloc>().add(FieldCreatorEvent.changedSortOrderPermissionSets(order)),
            ),
            BoolTableHeader(
              title: L10n.of('ADMIN_TOOL.PLATFORM.READ'),
              width: 150,
              value: allReadSelected,
              onChanged: (value) =>
                  context.read<FieldCreatorBloc>().add(FieldCreatorEvent.toggleAllReadPermissions(value)),
              onFilterChanged: (value) =>
                  context.read<FieldCreatorBloc>().add(FieldCreatorEvent.showOnlyPermissionWithReadAccess(value)),
            ),
            BoolTableHeader(
              title: L10n.of('ADMIN_TOOL.PLATFORM.CREATE'),
              width: 150,
              value: allWriteSelected,
              onChanged: (value) =>
                  context.read<FieldCreatorBloc>().add(FieldCreatorEvent.toggleAllWritePermissions(value)),
              onFilterChanged: (value) =>
                  context.read<FieldCreatorBloc>().add(FieldCreatorEvent.showOnlyPermissionWithWriteAccess(value)),
            ),
          ],
        ),
      ),
    );
  }
}
