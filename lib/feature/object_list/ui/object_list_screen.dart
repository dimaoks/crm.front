import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:platform_admin/common/constants/app_constants.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/add_button.dart';
import 'package:platform_admin/common/ui/platform_divider.dart';
import 'package:platform_admin/common/ui/platform_scaffold.dart';
import 'package:platform_admin/common/ui/table_header.dart';
import 'package:platform_admin/domain/model/table_item_config.dart';
import 'package:platform_admin/feature/object_list/bloc/object_list_bloc.dart';
import 'package:platform_admin/feature/object_list/bloc/object_list_state.dart';
import 'package:platform_admin/feature/object_list/data/object_list_cell_type.dart';
import 'package:platform_admin/feature/object_list/ui/object_item.dart';
import 'package:platform_admin/feature/object_list/ui/object_item_skeleton.dart';

class ObjectListScreen extends StatefulWidget {
  const ObjectListScreen({super.key});

  @override
  State<ObjectListScreen> createState() => _ObjectListScreenState();
}

class _ObjectListScreenState extends State<ObjectListScreen> {
  final ValueNotifier<double> _scrollPosition = ValueNotifier(0);

  @override
  void dispose() {
    _scrollPosition.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PlatformScaffold(
    body: LayoutBuilder(
      builder: (context, constraints) {
        const double typeWidth = 120;
        const double dividerWidth = 2;
        final calculatedColumnWidth = max(
          ((constraints.maxWidth - typeWidth - (dividerWidth * 4)) / 3).floor(),
          300,
        ).toDouble();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      L10n.of('ADMIN_TOOL.PLATFORM.OBJECTS'),
                      style: AppTypography.pxH1.copyWith(color: AppColorLight.gray2),
                    ),
                  ),
                  AddButton(
                    onPressed: () => context.go('./object/${AppConstants.createObjectApiName}'),
                    text: L10n.of('ADMIN_TOOL.PLATFORM.ADD'),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  color: AppColorLight.foregroundWhite,
                  boxShadow: const [BoxShadow(color: Color(0x1A020242), blurRadius: 48, offset: Offset(0, 4))],
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: AppColorLight.foregroundWhite),
                ),
                child: Column(
                  children: [
                    TableHeader<ObjectListCellType>(
                      headers: [
                        TableItemConfig<ObjectListCellType>(
                          width: calculatedColumnWidth,
                          type: ObjectListCellType.name,
                        ),
                        TableItemConfig<ObjectListCellType>(
                          width: calculatedColumnWidth,
                          type: ObjectListCellType.apiName,
                        ),
                        const TableItemConfig<ObjectListCellType>(width: typeWidth, type: ObjectListCellType.type),
                        TableItemConfig<ObjectListCellType>(
                          width: calculatedColumnWidth,
                          type: ObjectListCellType.description,
                        ),
                      ],
                      cellBuilder: (type) => switch (type) {
                        ObjectListCellType.name => _Header(
                          width: calculatedColumnWidth,
                          title: L10n.of('ADMIN_TOOL.PLATFORM.NAME'),
                        ),
                        ObjectListCellType.apiName => _Header(
                          width: calculatedColumnWidth,
                          title: L10n.of('ADMIN_TOOL.PLATFORM.API_NAME'),
                        ),
                        ObjectListCellType.type => _Header(
                          width: typeWidth,
                          title: L10n.of('ADMIN_TOOL.PLATFORM.TYPE'),
                        ),
                        ObjectListCellType.description => _Header(
                          width: calculatedColumnWidth,
                          title: L10n.of('ADMIN_TOOL.PLATFORM.DESCRIPTION'),
                        ),
                      },
                      scrollPosition: _scrollPosition,
                    ),
                    Expanded(
                      child: BlocBuilder<ObjectListBloc, ObjectListState>(
                        builder: (context, state) => switch (state) {
                          LoadingObjectListState() => ListView.separated(
                            itemCount: 35,
                            separatorBuilder: (context, index) => const PlatformDivider(height: 1, thickness: 1),
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (_, index) => ObjectItemSkeleton(
                              nameWidth: calculatedColumnWidth,
                              apiNameWidth: calculatedColumnWidth,
                              typeWidth: typeWidth,
                              descriptionWidth: calculatedColumnWidth,
                            ),
                          ),
                          ErrorObjectListState(:final message) => Center(child: Text(message)),
                          LoadedObjectListState(:final objects) => ListView.separated(
                            itemBuilder: (context, index) => ObjectItem(
                              item: objects[index],
                              nameWidth: calculatedColumnWidth,
                              apiNameWidth: calculatedColumnWidth,
                              typeWidth: typeWidth,
                              descriptionWidth: calculatedColumnWidth,
                              scrollPosition: _scrollPosition,
                            ),
                            separatorBuilder: (context, index) => const PlatformDivider(height: 1, thickness: 1),
                            itemCount: objects.length,
                          ),
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    ),
  );
}

class _Header extends StatelessWidget {
  const _Header({required this.width, required this.title});

  final double width;
  final String title;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(title, style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1)),
    ),
  );
}
