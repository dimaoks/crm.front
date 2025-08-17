import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/bloc/base_bloc.dart';
import 'package:platform_admin/domain/repository/metadata_repository.dart';
import 'package:platform_admin/feature/object_list/bloc/object_list_event.dart';
import 'package:platform_admin/feature/object_list/bloc/object_list_state.dart';

final class ObjectListBloc extends BaseBloc<ObjectListEvent, ObjectListState> {
  ObjectListBloc({required MetadataRepository metadataRepository})
    : _metadataRepository = metadataRepository,
      super(const ObjectListState.loading()) {
    on<FetchObjectListEvent>(_onFetchObjectList);
  }

  final MetadataRepository _metadataRepository;

  Future<void> _onFetchObjectList(FetchObjectListEvent event, Emitter<ObjectListState> emit) async {
    await executeLogic(() async {
      final objects = await _metadataRepository.getObjects();
      emit(ObjectListState.loaded(objects));
    }, onError: (error, exception, stackTrace) => emit(ObjectListState.error(error.toString())));
  }
}
