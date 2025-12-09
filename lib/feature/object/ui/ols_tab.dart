import 'dart:math';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/theme/app_color_light.dart';
import 'package:platform_admin/common/theme/app_typography.dart';
import 'package:platform_admin/common/ui/bool_table_header.dart';
import 'package:platform_admin/common/ui/platform_divider.dart';
import 'package:platform_admin/common/ui/string_table_header.dart';
import 'package:platform_admin/common/ui/table_header.dart';
import 'package:platform_admin/domain/model/sort_order.dart';
import 'package:platform_admin/domain/model/table_item_config.dart';
import 'package:platform_admin/feature/object/data/object_access_tab.dart';
import 'package:platform_admin/feature/object/data/ols_cell_type.dart';
import 'package:platform_admin/feature/object/data/ols_mock.dart';
import 'package:platform_admin/feature/object/data/owd_type.dart';
import 'package:platform_admin/feature/object/ui/object_access_item.dart';

class OlsTab extends StatefulWidget {
  const OlsTab({super.key});

  @override
  State<OlsTab> createState() => _OlsTabState();
}

class _OlsTabState extends State<OlsTab> {
  OwdType _selectedOwdType = OwdType.private;
  ObjectAccessTab _selectedAccessTab = ObjectAccessTab.roles;

  List<OlsMock> _usersMock = [
    const OlsMock(
      id: 1,
      name: 'John Doe',
      create: true,
      read: true,
      update: false,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 2,
      name: 'Jane Smith',
      create: false,
      read: true,
      update: true,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 3,
      name: 'Alice Johnson',
      create: true,
      read: true,
      update: true,
      delete: true,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 4,
      name: 'Bob Brown',
      create: false,
      read: false,
      update: false,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 5,
      name: 'Charlie Davis',
      create: true,
      read: true,
      update: true,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 6,
      name: 'Diana Evans',
      create: false,
      read: true,
      update: false,
      delete: true,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 11,
      name: 'Frank Green',
      create: false,
      read: true,
      update: false,
      delete: true,
      viewAll: false,
      modifyAll: false,
    ),

    const OlsMock(
      id: 12,
      name: 'Grace White',
      create: false,
      read: true,
      update: false,
      delete: true,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 13,
      name: 'Henry Black',
      create: true,
      read: true,
      update: false,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 14,
      name: 'Ivy Clark',
      create: false,
      read: true,
      update: true,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 15,
      name: 'Jack Lee',
      create: true,
      read: true,
      update: true,
      delete: true,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 16,
      name: 'Karen Young',
      create: false,
      read: false,
      update: false,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 17,
      name: 'Liam King',
      create: false,
      read: false,
      update: false,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 18,
      name: 'Mia Scott',
      create: false,
      read: true,
      update: false,
      delete: true,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 19,
      name: 'Noah Adams',
      create: true,
      read: true,
      update: false,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 20,
      name: 'Olivia Perez',
      create: false,
      read: true,
      update: true,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 21,
      name: 'Paul Turner',
      create: true,
      read: true,
      update: true,
      delete: true,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 22,
      name: 'Quinn Harris',
      create: false,
      read: false,
      update: false,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 23,
      name: 'Ruby Walker',
      create: true,
      read: true,
      update: true,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 24,
      name: 'Sam Carter',
      create: false,
      read: true,
      update: false,
      delete: true,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 25,
      name: 'Tina Morgan',
      create: true,
      read: true,
      update: false,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 26,
      name: 'Uma Foster',
      create: false,
      read: true,
      update: true,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 27,
      name: 'Victor Reed',
      create: true,
      read: true,
      update: true,
      delete: true,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 28,
      name: 'Wendy Brooks',
      create: false,
      read: false,
      update: false,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 29,
      name: 'Xander Price',
      create: true,
      read: true,
      update: true,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 30,
      name: 'Yara Bell',
      create: false,
      read: true,
      update: false,
      delete: true,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 31,
      name: 'Zane Mills',
      create: true,
      read: true,
      update: false,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 32,
      name: 'Abby Lane',
      create: false,
      read: true,
      update: true,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
  ];

  List<OlsMock> _rolesMock = [
    const OlsMock(
      id: 7,
      name: 'General',
      create: true,
      read: true,
      update: false,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 8,
      name: 'User DK',
      create: false,
      read: true,
      update: true,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 9,
      name: 'User EN',
      create: true,
      read: true,
      update: true,
      delete: true,
      viewAll: false,
      modifyAll: false,
    ),
    const OlsMock(
      id: 10,
      name: 'User Template',
      create: false,
      read: false,
      update: false,
      delete: false,
      viewAll: false,
      modifyAll: false,
    ),
  ];

  late List<OlsMock> searchedResult = getSearchedResult();

  String _search = '';
  SortOrder _sortOrder = SortOrder.ascending;
  bool _hideInactive = false;
  final Map<OlsCellType, bool?> _columnFilters = {};

  final ValueNotifier<double> _scrollPosition = ValueNotifier(0);

  List<OlsMock> getSearchedResult() => (_selectedAccessTab == ObjectAccessTab.roles ? _rolesMock : _usersMock)
      .where(
        (mock) =>
            (mock.name.split(' ')).any((part) => part.toLowerCase().contains(_search.toLowerCase())) ||
            mock.name.toLowerCase().contains(_search.toLowerCase()),
      )
      .where(
        (mock) => _selectedAccessTab == ObjectAccessTab.users && _hideInactive
            ? mock.create || mock.read || mock.update || mock.delete || mock.viewAll || mock.modifyAll
            : true,
      )
      .where((mock) {
        for (final filter in _columnFilters.entries) {
          final cellType = filter.key;
          final filterValue = filter.value;

          if (filterValue != null) {
            final cellValue = switch (cellType) {
              OlsCellType.create => mock.create,
              OlsCellType.read => mock.read,
              OlsCellType.update => mock.update,
              OlsCellType.delete => mock.delete,
              OlsCellType.viewAll => mock.viewAll,
              OlsCellType.modifyAll => mock.modifyAll,
              OlsCellType.name => null,
            };

            if (cellValue != filterValue) {
              return false;
            }
          }
        }

        return true;
      })
      .sorted((a, b) => _sortOrder == SortOrder.ascending ? a.name.compareTo(b.name) : b.name.compareTo(a.name))
      .toList();

  @override
  void dispose() {
    _scrollPosition.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final double calculatedColumnWidth = max(constraints.maxWidth - (140 * 6) - 16, 300);

      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              L10n.of('ADMIN_TOOL.PLATFORM.OWD'),
              style: AppTypography.pxH1.copyWith(color: AppColorLight.gray2),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.start,
              spacing: 8,
              runSpacing: 8,
              children: [
                OWDItem(
                  title: L10n.of('ADMIN_TOOL.PLATFORM.OWD_PRIVATE'),
                  description: L10n.of('ADMIN_TOOL.PLATFORM.OWD_PRIVATE_DESC'),
                  isSelected: _selectedOwdType == OwdType.private,
                  onPressed: () => setState(() => _selectedOwdType = OwdType.private),
                ),
                OWDItem(
                  title: L10n.of('ADMIN_TOOL.PLATFORM.OWD_PUBLIC_READ_ONLY'),
                  description: L10n.of('ADMIN_TOOL.PLATFORM.OWD_PUBLIC_READ_ONLY_DESC'),
                  isSelected: _selectedOwdType == OwdType.publicReadOnly,
                  onPressed: () => setState(() => _selectedOwdType = OwdType.publicReadOnly),
                ),
                OWDItem(
                  title: L10n.of('ADMIN_TOOL.PLATFORM.OWD_PUBLIC_READ_WRITE'),
                  description: L10n.of('ADMIN_TOOL.PLATFORM.OWD_PUBLIC_READ_WRITE_DESC'),
                  isSelected: _selectedOwdType == OwdType.publicReadWrite,
                  onPressed: () => setState(() => _selectedOwdType = OwdType.publicReadWrite),
                ),
                OWDItem(
                  title: L10n.of('ADMIN_TOOL.PLATFORM.OWD_CONTROLLED_BY_PARENT'),
                  description: L10n.of('ADMIN_TOOL.PLATFORM.OWD_CONTROLLED_BY_PARENT_DESC'),
                  isSelected: _selectedOwdType == OwdType.controlledByParent,
                  onPressed: () => setState(() => _selectedOwdType = OwdType.controlledByParent),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              L10n.of('ADMIN_TOOL.PLATFORM.OBJECT_ACCESS'),
              style: AppTypography.pxH1.copyWith(color: AppColorLight.gray2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(4).copyWith(left: 8),
            child: Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      _ObjectAccessTab(
                        label: L10n.of('ADMIN_TOOL.PLATFORM.ROLES'),
                        counter: _rolesMock.length.toString(),
                        selected: _selectedAccessTab == ObjectAccessTab.roles,
                        onPressed: () => setState(() {
                          _selectedAccessTab = ObjectAccessTab.roles;
                          _search = '';

                          searchedResult = getSearchedResult();
                        }),
                      ),
                      _ObjectAccessTab(
                        label: L10n.of('ADMIN_TOOL.PLATFORM.USERS'),
                        counter: _usersMock.length.toString(),
                        selected: _selectedAccessTab == ObjectAccessTab.users,
                        onPressed: () => setState(() {
                          _selectedAccessTab = ObjectAccessTab.users;
                          _search = '';

                          searchedResult = getSearchedResult();
                        }),
                      ),
                    ],
                  ),
                ),
                if (_selectedAccessTab == ObjectAccessTab.users)
                  Row(
                    spacing: 4,
                    children: [
                      SizedBox(
                        height: 32,
                        child: FittedBox(
                          child: Switch(
                            value: _hideInactive,
                            onChanged: (_) {
                              setState(() {
                                _hideInactive = !_hideInactive;
                                searchedResult = getSearchedResult();
                              });
                            },
                            thumbColor: WidgetStateProperty.resolveWith((states) {
                              if (states.contains(WidgetState.disabled)) return AppColorLight.pxDisabled;
                              if (states.contains(WidgetState.selected)) return AppColorLight.pxAction;

                              return AppColorLight.gray2;
                            }),
                            trackColor: WidgetStateColor.resolveWith((states) {
                              if (states.contains(WidgetState.disabled)) return Colors.white;
                              if (states.contains(WidgetState.selected)) return const Color(0x33006DFF);

                              return AppColorLight.pxShadedBackground;
                            }),
                            trackOutlineWidth: WidgetStateProperty.all(1),
                            trackOutlineColor: WidgetStateProperty.resolveWith((states) {
                              if (states.contains(WidgetState.disabled)) return AppColorLight.pxDisabled;
                              if (states.contains(WidgetState.selected)) return const Color(0x66006DFF);

                              return const Color(0x66828282);
                            }),
                          ),
                        ),
                      ),
                      Text(
                        L10n.of('ADMIN_TOOL.PLATFORM.HIDE_INACTIVE'),
                        style: GoogleFonts.ibmPlexSans(
                          color: AppColorLight.gray1,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          TableHeader<OlsCellType>(
            withSeparators: false,
            decoration: const BoxDecoration(
              color: Color(0xFFF9FAFB),
              borderRadius: BorderRadius.only(topLeft: Radius.circular(4), topRight: Radius.circular(4)),
              border: Border(bottom: BorderSide(color: AppColorLight.gray5)),
            ),
            height: null,
            headers: [
              TableItemConfig<OlsCellType>(width: calculatedColumnWidth, type: OlsCellType.name),
              const TableItemConfig<OlsCellType>(width: 140, type: OlsCellType.create),
              const TableItemConfig<OlsCellType>(width: 140, type: OlsCellType.read),
              const TableItemConfig<OlsCellType>(width: 140, type: OlsCellType.update),
              const TableItemConfig<OlsCellType>(width: 140, type: OlsCellType.delete),
              const TableItemConfig<OlsCellType>(width: 140, type: OlsCellType.viewAll),
              const TableItemConfig<OlsCellType>(width: 140, type: OlsCellType.modifyAll),
            ],
            cellBuilder: (type) => switch (type) {
              OlsCellType.name => StringTableHeader(
                width: calculatedColumnWidth,
                title: L10n.of('ADMIN_TOOL.PLATFORM.NAME'),
                sortOrder: _sortOrder,
                onSearchChanged: (value) => setState(() {
                  _search = value;

                  searchedResult = getSearchedResult();
                }),
                onSortChanged: (newOrder) => setState(() {
                  _sortOrder = newOrder;
                  searchedResult = getSearchedResult();
                }),
              ),
              OlsCellType.create => BoolTableHeader(
                width: 140,
                title: L10n.of('ADMIN_TOOL.PLATFORM.CREATE'),
                onFilterChanged: (value) {
                  setState(() {
                    if (value == null) {
                      _columnFilters.remove(OlsCellType.create);
                    } else {
                      _columnFilters[OlsCellType.create] = value;
                    }

                    searchedResult = getSearchedResult();
                  });
                },
                value: searchedResult.every((item) => item.create) && searchedResult.isNotEmpty,
                onChanged: searchedResult.every((item) => item.modifyAll || item.viewAll)
                    ? null
                    : _selectedAccessTab == ObjectAccessTab.roles
                    ? (value) {
                        setState(() {
                          final updatedItems = _rolesMock.map((mock) {
                            if (mock.modifyAll || mock.viewAll) return mock;

                            return mock.copyWith(create: value, read: mock.read || value == true);
                          }).toList();

                          _rolesMock = updatedItems;
                          searchedResult = getSearchedResult();
                        });
                      }
                    : null,
              ),
              OlsCellType.read => BoolTableHeader(
                width: 140,
                title: L10n.of('ADMIN_TOOL.PLATFORM.READ'),
                onFilterChanged: (value) {
                  setState(() {
                    if (value == null) {
                      _columnFilters.remove(OlsCellType.read);
                    } else {
                      _columnFilters[OlsCellType.read] = value;
                    }

                    searchedResult = getSearchedResult();
                  });
                },
                value: searchedResult.every((item) => item.read) && searchedResult.isNotEmpty,
                onChanged: searchedResult.every((item) => item.viewAll || item.modifyAll)
                    ? null
                    : _selectedAccessTab == ObjectAccessTab.roles
                    ? (value) {
                        setState(() {
                          final updatedItems = _rolesMock.map((mock) {
                            if (mock.modifyAll || mock.viewAll) return mock;

                            return mock.copyWith(
                              read: value,
                              create: value ? mock.create : false,
                              update: value ? mock.update : false,
                              delete: value ? mock.delete : false,
                            );
                          }).toList();

                          _rolesMock = updatedItems;
                          searchedResult = getSearchedResult();
                        });
                      }
                    : null,
              ),
              OlsCellType.update => BoolTableHeader(
                width: 140,
                title: L10n.of('ADMIN_TOOL.PLATFORM.UPDATE'),
                onFilterChanged: (value) {
                  setState(() {
                    if (value == null) {
                      _columnFilters.remove(OlsCellType.update);
                    } else {
                      _columnFilters[OlsCellType.update] = value;
                    }

                    searchedResult = getSearchedResult();
                  });
                },
                value: searchedResult.every((item) => item.update) && searchedResult.isNotEmpty,
                onChanged: searchedResult.every((item) => item.modifyAll || item.viewAll)
                    ? null
                    : _selectedAccessTab == ObjectAccessTab.roles
                    ? (value) {
                        setState(() {
                          final updatedItems = _rolesMock.map((mock) {
                            if (mock.modifyAll || mock.viewAll) return mock;

                            return mock.copyWith(update: value, read: mock.read || value == true);
                          }).toList();

                          _rolesMock = updatedItems;
                          searchedResult = getSearchedResult();
                        });
                      }
                    : null,
              ),
              OlsCellType.delete => BoolTableHeader(
                width: 140,
                title: L10n.of('ADMIN_TOOL.PLATFORM.DELETE'),
                onFilterChanged: (value) {
                  setState(() {
                    if (value == null) {
                      _columnFilters.remove(OlsCellType.delete);
                    } else {
                      _columnFilters[OlsCellType.delete] = value;
                    }

                    searchedResult = getSearchedResult();
                  });
                },
                value: searchedResult.every((item) => item.delete) && searchedResult.isNotEmpty,
                onChanged: searchedResult.every((item) => item.modifyAll || item.viewAll)
                    ? null
                    : _selectedAccessTab == ObjectAccessTab.roles
                    ? (value) {
                        setState(() {
                          final updatedItems = _rolesMock.map((mock) {
                            if (mock.modifyAll || mock.viewAll) return mock;

                            return mock.copyWith(delete: value, read: mock.read || value);
                          }).toList();

                          _rolesMock = updatedItems;
                          searchedResult = getSearchedResult();
                        });
                      }
                    : null,
              ),
              OlsCellType.viewAll => BoolTableHeader(
                width: 140,
                title: L10n.of('ADMIN_TOOL.PLATFORM.VIEW_ALL'),
                onFilterChanged: (value) {
                  setState(() {
                    if (value == null) {
                      _columnFilters.remove(OlsCellType.viewAll);
                    } else {
                      _columnFilters[OlsCellType.viewAll] = value;
                    }

                    searchedResult = getSearchedResult();
                  });
                },
                value: searchedResult.every((item) => item.viewAll) && searchedResult.isNotEmpty,
                onChanged: _selectedAccessTab == ObjectAccessTab.roles && searchedResult.isNotEmpty
                    ? (value) {
                        setState(() {
                          final updatedItems = _rolesMock
                              .map(
                                (mock) => value
                                    ? mock.copyWith(
                                        create: false,
                                        update: false,
                                        delete: false,
                                        read: true,
                                        viewAll: true,
                                        modifyAll: false,
                                      )
                                    : mock.copyWith(viewAll: false),
                              )
                              .toList();

                          _rolesMock = updatedItems;
                          searchedResult = getSearchedResult();
                        });
                      }
                    : null,
              ),
              OlsCellType.modifyAll => BoolTableHeader(
                width: 140,
                title: L10n.of('ADMIN_TOOL.PLATFORM.MODIFY_ALL'),
                onFilterChanged: (value) {
                  setState(() {
                    if (value == null) {
                      _columnFilters.remove(OlsCellType.modifyAll);
                    } else {
                      _columnFilters[OlsCellType.modifyAll] = value;
                    }

                    searchedResult = getSearchedResult();
                  });
                },
                value: searchedResult.every((item) => item.modifyAll) && searchedResult.isNotEmpty,
                onChanged: _selectedAccessTab == ObjectAccessTab.roles && searchedResult.isNotEmpty
                    ? (value) {
                        setState(() {
                          final updatedItems = _rolesMock
                              .map(
                                (mock) => value == true
                                    ? mock.copyWith(
                                        create: true,
                                        update: true,
                                        delete: true,
                                        read: true,
                                        modifyAll: true,
                                        viewAll: false,
                                      )
                                    : mock.copyWith(modifyAll: false),
                              )
                              .toList();

                          _rolesMock = updatedItems;
                          searchedResult = getSearchedResult();
                        });
                      }
                    : null,
              ),
            },
            scrollPosition: _scrollPosition,
          ),

          Expanded(
            child: Container(
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                color: AppColorLight.foregroundWhite,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColorLight.foregroundWhite),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                      itemBuilder: (context, index) => ObjectAccessItem(
                        item: searchedResult[index],
                        nameWidth: calculatedColumnWidth,
                        checkboxWidth: 140,
                        scrollPosition: _scrollPosition,
                        disabled: _selectedAccessTab == ObjectAccessTab.users,
                        onChanged: (value) {
                          setState(() {
                            final item = searchedResult[index];

                            final updatedItems = (_selectedAccessTab == ObjectAccessTab.roles ? _rolesMock : _usersMock)
                                .map((mock) {
                                  if (item.id == mock.id) {
                                    return switch (value.$1) {
                                      OlsCellType.create => mock.copyWith(
                                        create: value.$2,
                                        read: mock.read || value.$2,
                                      ),
                                      OlsCellType.read =>
                                        value.$2
                                            ? mock.copyWith(read: value.$2)
                                            : mock.copyWith(create: false, update: false, delete: false, read: false),
                                      OlsCellType.update => mock.copyWith(
                                        update: value.$2,
                                        read: mock.read || value.$2,
                                      ),
                                      OlsCellType.delete => mock.copyWith(
                                        delete: value.$2,
                                        read: mock.read || value.$2,
                                      ),
                                      OlsCellType.viewAll =>
                                        value.$2
                                            ? mock.copyWith(
                                                create: false,
                                                update: false,
                                                delete: false,
                                                read: true,
                                                viewAll: true,
                                                modifyAll: false,
                                              )
                                            : mock.copyWith(viewAll: false),
                                      OlsCellType.modifyAll =>
                                        value.$2
                                            ? mock.copyWith(
                                                create: true,
                                                update: true,
                                                delete: true,
                                                read: true,
                                                modifyAll: true,
                                                viewAll: false,
                                              )
                                            : mock.copyWith(modifyAll: false),
                                      _ => mock,
                                    };
                                  }

                                  return mock;
                                })
                                .toList();

                            if (_selectedAccessTab == ObjectAccessTab.roles) {
                              _rolesMock = updatedItems;
                            } else {
                              _usersMock = updatedItems;
                            }

                            searchedResult = getSearchedResult();
                          });
                        },
                      ),
                      separatorBuilder: (context, index) => const PlatformDivider(height: 1, thickness: 1),
                      itemCount: searchedResult.length,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    },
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

class _ObjectAccessTab extends StatefulWidget {
  const _ObjectAccessTab({required this.label, required this.counter, required this.selected, required this.onPressed});

  final String label;
  final String counter;
  final VoidCallback onPressed;
  final bool selected;

  @override
  State<_ObjectAccessTab> createState() => _ObjectAccessTabState();
}

class _ObjectAccessTabState extends State<_ObjectAccessTab> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) => InkWell(
    onHover: (value) => setState(() => _isHovering = value),
    onTap: widget.onPressed,
    child: AnimatedContainer(
      duration: Durations.short2,
      padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 8),
      decoration: BoxDecoration(
        border: widget.selected ? Border.all(color: AppColorLight.pxSubtleShadeBorders) : const Border(),
        borderRadius: BorderRadius.circular(4),
        color: widget.selected
            ? AppColorLight.foregroundWhite
            : _isHovering
            ? AppColorLight.pxHoverAccent
            : AppColorLight.pxBackground,
        // boxShadow: [
        //   if (widget.selected) const BoxShadow(color: Color(0x1A536BFF), blurRadius: 1, offset: Offset(0, 1)),
        // ],
      ),
      child: Row(
        spacing: 4,
        children: [
          Text(widget.label, style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray1)),
          Text(widget.counter, style: AppTypography.pxBodyMedium.copyWith(color: AppColorLight.gray3)),
        ],
      ),
    ),
  );
}

class OWDItem extends StatefulWidget {
  const OWDItem({
    super.key,
    required this.title,
    required this.description,
    required this.isSelected,
    required this.onPressed,
  });

  final String title;
  final String description;
  final bool isSelected;
  final VoidCallback onPressed;

  @override
  State<OWDItem> createState() => _OWDItemState();
}

class _OWDItemState extends State<OWDItem> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: widget.onPressed,
    onHover: (value) => setState(() => _isHovering = value),
    child: Container(
      width: 264.75,
      height: 78,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: AppColorLight.pxSubtleShadeBorders),
        borderRadius: BorderRadius.circular(4),
        color: _isHovering ? AppColorLight.pxHoverAccent : AppColorLight.foregroundWhite,
        // boxShadow: const [BoxShadow(color: Color(0x1A536BFF), blurRadius: 1, offset: Offset(0, 1))],
      ),
      child: Row(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OWDRadioButton(isSelected: widget.isSelected),
          Expanded(
            child: Column(
              spacing: 4,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(widget.title, style: AppTypography.pxH2.copyWith(color: AppColorLight.gray1)),
                Text(
                  widget.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.pxBody.copyWith(color: AppColorLight.gray3, letterSpacing: 0, height: 1),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class OWDRadioButton extends StatelessWidget {
  const OWDRadioButton({super.key, required this.isSelected});

  final bool isSelected;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    height: 24,
    width: 24,
    duration: Durations.short2,
    margin: const EdgeInsets.all(2),
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: isSelected ? AppColorLight.pxAction : AppColorLight.foregroundWhite,
      border: Border.all(color: isSelected ? AppColorLight.pxAction : AppColorLight.gray3, width: 2),
    ),
    child: const Center(child: Icon(Icons.check, color: AppColorLight.foregroundWhite, size: 14)),
  );
}
