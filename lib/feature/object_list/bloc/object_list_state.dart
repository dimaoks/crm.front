import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';

part 'object_list_state.freezed.dart';

@freezed
sealed class ObjectListState with _$ObjectListState {
  const factory ObjectListState.loading() = LoadingObjectListState;

  const factory ObjectListState.loaded(List<ObjectMetadata> objects) = LoadedObjectListState;

  const factory ObjectListState.error(String message) = ErrorObjectListState;
}
