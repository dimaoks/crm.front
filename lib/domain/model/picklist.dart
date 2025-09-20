import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/picklist_option.dart';

part 'picklist.freezed.dart';

@freezed
abstract class Picklist with _$Picklist {
  const factory Picklist({required String id, required String name, required List<PicklistOption> options}) = _Picklist;

  factory Picklist.empty() => const Picklist(id: '', name: 'Create a custom set…', options: []);

  factory Picklist.custom({List<PicklistOption> options = const []}) =>
      Picklist(id: '', name: 'Create a custom set…', options: options);
}
