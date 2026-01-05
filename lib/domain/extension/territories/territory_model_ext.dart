import 'package:intl/intl.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';

extension TerritoryModelExt on TerritoryModel {
  static final _dateFormatter = DateFormat('dd.MM.yyyy');

  String get formatDateRange {
    final from = _dateFormatter.format(dateStart);
    final to = _dateFormatter.format(dateEnd);
    final separator = L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MANAGER_ALL_TO');
    return '$from $separator $to';
  }
}
