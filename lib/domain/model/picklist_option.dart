import 'package:freezed_annotation/freezed_annotation.dart';

part 'picklist_option.freezed.dart';

@freezed
abstract class PicklistOption with _$PicklistOption {
  const factory PicklistOption({required String name, required String apiValue}) = _PicklistOption;
}
