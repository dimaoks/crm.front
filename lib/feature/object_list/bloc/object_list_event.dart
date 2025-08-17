import 'package:freezed_annotation/freezed_annotation.dart';

part 'object_list_event.freezed.dart';

@freezed
sealed class ObjectListEvent with _$ObjectListEvent {
  const factory ObjectListEvent.fetch() = FetchObjectListEvent;
}
