import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/domain/model/object_type.dart';
import 'package:platform_admin/domain/repository/metadata_repository.dart';
import 'package:platform_admin/feature/object_list/bloc/object_list_bloc.dart';
import 'package:platform_admin/feature/object_list/bloc/object_list_event.dart';
import 'package:platform_admin/feature/object_list/bloc/object_list_state.dart';

class MockMetadataRepository extends Mock implements MetadataRepository {}

void main() {
  group('ObjectListBloc', () {
    late ObjectListBloc bloc;
    late MockMetadataRepository mockRepository;

    setUp(() {
      mockRepository = MockMetadataRepository();
      bloc = ObjectListBloc(metadataRepository: mockRepository);
    });

    tearDown(() {
      bloc.close();
    });

    group('Initial state', () {
      test('test_shouldEmitLoadingState_whenBlocIsCreated', () {
        expect(bloc.state, const ObjectListState.loading());
      });
    });

    group('Fetch object list events', () {
      final testObjects = [
        const ObjectMetadata(
          id: '1',
          label: 'Test Object 1',
          apiName: 'test_object_1',
          type: ObjectType.system,
          description: 'Test description 1',
        ),
        const ObjectMetadata(
          id: '2',
          label: 'Test Object 2',
          apiName: 'test_object_2',
          type: ObjectType.custom,
          description: 'Test description 2',
        ),
      ];

      blocTest<ObjectListBloc, ObjectListState>(
        'test_shouldEmitLoadedState_whenFetchObjectListEventIsSuccessful',
        build: () {
          when(() => mockRepository.getObjects()).thenAnswer((_) async => testObjects);
          return bloc;
        },
        act: (bloc) => bloc.add(const ObjectListEvent.fetch()),
        expect: () => [ObjectListState.loaded(testObjects)],
        verify: (_) => verify(() => mockRepository.getObjects()).called(1),
      );

      blocTest<ObjectListBloc, ObjectListState>(
        'test_shouldEmitLoadedStateWithEmptyList_whenRepositoryReturnsEmptyList',
        build: () {
          when(() => mockRepository.getObjects()).thenAnswer((_) async => <ObjectMetadata>[]);
          return bloc;
        },
        act: (bloc) => bloc.add(const ObjectListEvent.fetch()),
        expect: () => [const ObjectListState.loaded(<ObjectMetadata>[])],
        verify: (_) {
          verify(() => mockRepository.getObjects()).called(1);
        },
      );
    });

    group('Error handling', () {
      blocTest<ObjectListBloc, ObjectListState>(
        'test_shouldEmitErrorState_whenFetchObjectListEventFails',
        build: () {
          when(() => mockRepository.getObjects()).thenThrow(Exception('Failed to fetch objects'));
          return bloc;
        },
        act: (bloc) => bloc.add(const ObjectListEvent.fetch()),
        expect: () => [
          isA<ObjectListState>().having(
            (state) => state.toString().contains('Failed to fetch objects'),
            'error message contains expected text',
            true,
          ),
        ],
        verify: (_) {
          verify(() => mockRepository.getObjects()).called(1);
        },
      );

      blocTest<ObjectListBloc, ObjectListState>(
        'test_shouldEmitErrorState_whenRepositoryThrowsException',
        build: () {
          when(() => mockRepository.getObjects()).thenThrow('Network error');
          return bloc;
        },
        act: (bloc) => bloc.add(const ObjectListEvent.fetch()),
        expect: () => [
          isA<ObjectListState>().having(
            (state) => state.toString().contains('Network error'),
            'error message contains expected text',
            true,
          ),
        ],
        verify: (_) {
          verify(() => mockRepository.getObjects()).called(1);
        },
      );
    });

    group('Multiple fetch operations', () {
      final testObjects = [
        const ObjectMetadata(
          id: '1',
          label: 'Test Object',
          apiName: 'test_object',
          type: ObjectType.system,
          description: 'Test description',
        ),
      ];

      blocTest<ObjectListBloc, ObjectListState>(
        'test_shouldHandleMultipleFetchEvents_whenMultipleEventsAreAdded',
        build: () {
          when(() => mockRepository.getObjects()).thenAnswer((_) async => testObjects);
          return bloc;
        },
        act: (bloc) {
          bloc.add(const ObjectListEvent.fetch());
          bloc.add(const ObjectListEvent.fetch());
        },
        expect: () => [ObjectListState.loaded(testObjects)],
        verify: (_) {
          verify(() => mockRepository.getObjects()).called(2);
        },
      );
    });

    group('Cancellation handling', () {
      blocTest<ObjectListBloc, ObjectListState>(
        'test_shouldCancelPreviousOperation_whenNewFetchEventIsAdded',
        build: () {
          when(() => mockRepository.getObjects()).thenAnswer((_) async {
            await Future.delayed(const Duration(milliseconds: 100));
            return [
              const ObjectMetadata(
                id: '1',
                label: 'Test Object',
                apiName: 'test_object',
                type: ObjectType.system,
                description: 'Test description',
              ),
            ];
          });
          return bloc;
        },
        act: (bloc) {
          bloc.add(const ObjectListEvent.fetch());
          bloc.add(const ObjectListEvent.fetch());
        },
        expect: () => [
          const ObjectListState.loaded([
            ObjectMetadata(
              id: '1',
              label: 'Test Object',
              apiName: 'test_object',
              type: ObjectType.system,
              description: 'Test description',
            ),
          ]),
        ],
        verify: (_) => verify(() => mockRepository.getObjects()).called(2),
        wait: const Duration(milliseconds: 200),
      );
    });

    group('Edge cases', () {
      blocTest<ObjectListBloc, ObjectListState>(
        'test_shouldHandleNullErrorMessage_whenExceptionHasNullMessage',
        build: () {
          when(() => mockRepository.getObjects()).thenThrow(Exception(null));
          return bloc;
        },
        act: (bloc) => bloc.add(const ObjectListEvent.fetch()),
        expect: () => [
          isA<ObjectListState>().having(
            (state) => state.toString().contains('Exception'),
            'error message contains expected text',
            true,
          ),
        ],
      );

      blocTest<ObjectListBloc, ObjectListState>(
        'test_shouldHandleLongErrorMessage_whenExceptionHasVeryLongMessage',
        build: () {
          final longMessage = 'A' * 1000;
          when(() => mockRepository.getObjects()).thenThrow(Exception(longMessage));
          return bloc;
        },
        act: (bloc) => bloc.add(const ObjectListEvent.fetch()),
        expect: () => [
          isA<ObjectListState>().having(
            (state) => state.toString().contains('Exception'),
            'error message contains Exception',
            true,
          ),
        ],
      );
    });
  });
}
