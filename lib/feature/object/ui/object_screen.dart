import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/ui/platform_scaffold.dart';
import 'package:platform_admin/feature/object/bloc/object_bloc.dart';
import 'package:platform_admin/feature/object/bloc/object_state.dart';
import 'package:platform_admin/feature/object/data/object_menu_item.dart';
import 'package:platform_admin/feature/object/ui/fields_tab.dart';
import 'package:platform_admin/feature/object/ui/left_column.dart';
import 'package:platform_admin/feature/object/ui/ols_tab.dart';
import 'package:platform_admin/feature/object/ui/settings_tab.dart';

class ObjectScreen extends StatelessWidget {
  const ObjectScreen({super.key});

  @override
  Widget build(BuildContext context) => PlatformScaffold(
    body: LayoutBuilder(
      builder: (context, constraints) {
        final double leftColumnWidth = max(constraints.maxWidth * 0.25, 300);
        final double rightColumnWidth = constraints.maxWidth - leftColumnWidth - 16;

        return Stack(
          children: [
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.only(top: 14),
                child: BlocBuilder<ObjectBloc, ObjectState>(
                  builder: (context, state) => AnimatedSwitcher(
                    duration: Durations.short3,
                    child: switch (state) {
                      LoadingObjectState() => const Center(child: CircularProgressIndicator()),
                      LoadedObjectState(
                        :final object,
                        :final selectedMenuItem,
                        :final selectedField,
                        :final allowedMenuItems,
                      ) =>
                        Row(
                          spacing: 16,
                          children: [
                            SizedBox(
                              width: leftColumnWidth,
                              height: constraints.maxHeight,
                              child: LeftColumn(
                                object: object.value,
                                selectedMenuItem: selectedMenuItem,
                                allowedMenuItems: allowedMenuItems,
                              ),
                            ),
                            SizedBox(
                              width: rightColumnWidth,
                              height: constraints.maxHeight,
                              child: switch (selectedMenuItem) {
                                ObjectMenuItem.field => FieldsTab(object: object.value, selectedField: selectedField),
                                ObjectMenuItem.settings => SettingsTab(object: object),
                                ObjectMenuItem.ols => const OlsTab(),
                              },
                            ),
                          ],
                        ),
                      ErrorObjectState(:final message) => Center(child: Text(message)),
                    },
                  ),
                ),
              ),
            ),
            // Positioned(
            //   width: constraints.maxWidth / 2,
            //   right: 0,
            //   top: 0,
            //   bottom: 0,
            //   child: const FieldCreatorScope(child: FieldCreatorScreen()),
            // ),
          ],
        );
      },
    ),
  );
}
