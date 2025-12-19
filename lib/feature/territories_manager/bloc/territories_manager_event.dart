import 'package:freezed_annotation/freezed_annotation.dart';

part 'territories_manager_event.freezed.dart';

@freezed
sealed class TerritoriesManagerEvent with _$TerritoriesManagerEvent {
  const factory TerritoriesManagerEvent.fetch() = FetchTerritoriesManagerEvent;
}
