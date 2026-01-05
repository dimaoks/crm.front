import 'package:platform_admin/common/localization/l10n.dart';

enum TerritoryModelStatus {
  active,
  inactive;

  static List<TerritoryModelStatus> get availableStatuses => [
    TerritoryModelStatus.active,
    TerritoryModelStatus.inactive,
  ];

  String get translate => switch (this) {
    TerritoryModelStatus.active => L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_ACTIVE'),
    TerritoryModelStatus.inactive => L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_INACTIVE'),
  };
}
