import 'package:freezed_annotation/freezed_annotation.dart';

part 'territory_list_item_model.freezed.dart';

@freezed
abstract class TerritoryListItemModel with _$TerritoryListItemModel {
  const factory TerritoryListItemModel({
    required String id,
    required String name,
    required bool hasChild,
    TerritoryListItemModel? parent,
    @Default([]) List<TerritoryListItemModel> items,
  }) = _TerritoryListItemModel;
}
