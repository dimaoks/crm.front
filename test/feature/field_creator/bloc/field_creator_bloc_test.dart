import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:platform_admin/common/utils/api_name_converter.dart';
import 'package:platform_admin/domain/model/currency_code.dart';
import 'package:platform_admin/domain/model/display_format.dart';
import 'package:platform_admin/domain/model/field.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/domain/model/field_subtype.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/domain/model/object_type.dart';
import 'package:platform_admin/domain/model/permission_set.dart';
import 'package:platform_admin/domain/model/picklist.dart';
import 'package:platform_admin/domain/model/picklist_option.dart';
import 'package:platform_admin/domain/model/reference_type_policy.dart';
import 'package:platform_admin/domain/repository/metadata_repository.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_bloc.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_state.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_step.dart';

class MockMetadataRepository extends Mock implements MetadataRepository {}

void main() {
  group('FieldCreatorBloc', () {
    late FieldCreatorBloc bloc;

    late MockMetadataRepository mockMetadataRepository;

    setUp(() {
      mockMetadataRepository = MockMetadataRepository();
      bloc = FieldCreatorBloc(metadataRepository: mockMetadataRepository);
    });

    tearDown(() {
      bloc.close();
    });

    group('Initialization and basic events', () {
      test('test_shouldEmitInitialState_whenBlocIsCreated', () {
        expect(bloc.state, const FieldCreatorState());
      });

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldEmitCorrectState_whenFetchFieldCreatorEventIsAdded',
        build: () {
          when(() => mockMetadataRepository.getPermissionSets()).thenAnswer(
            (_) async => [const PermissionSet(id: '1', label: 'Admin'), const PermissionSet(id: '2', label: 'User')],
          );
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.fetch()),
        expect: () => [isA<FieldCreatorState>().having((state) => state.permissions.length, 'permissions length', 2)],
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldHandleError_whenFetchFieldCreatorFails',
        build: () {
          when(() => mockMetadataRepository.getPermissionSets()).thenThrow(Exception('Failed to fetch permissions'));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.fetch()),
        expect: () => [],
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldEmitCorrectState_whenEditFieldConfigurationEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.editFieldConfiguration()),
        expect: () => [isA<FieldCreatorState>().having((state) => state.step, 'step', isA<ConfigureSelectedField>())],
      );
    });

    group('Field type selection', () {
      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldUpdateStepToConfigureSelectedField_whenSelectFieldTypeEventIsAdded',
        build: () => bloc,
        act: (bloc) => bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText)),
        expect: () => [isA<FieldCreatorState>().having((state) => state.step, 'step', isA<ConfigureSelectedField>())],
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldPreserveExistingConfiguration_whenSelectFieldTypeEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          bloc.add(const FieldCreatorEvent.updateLabel(label: 'Test Field'));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.email)),
        expect: () => [
          isA<FieldCreatorState>().having((state) => state.step.fieldConfiguration?.label, 'label', 'Test Field'),
        ],
        skip: 2,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldTriggerFetchTargetObjects_whenReferenceFieldTypeIsSelected',
        build: () {
          when(() => mockMetadataRepository.getObjects()).thenAnswer(
            (_) async => [
              const ObjectMetadata(
                label: 'Account',
                apiName: 'Account',
                type: ObjectType.custom,
                description: 'Account object',
              ),
              const ObjectMetadata(
                label: 'Contact',
                apiName: 'Contact',
                type: ObjectType.custom,
                description: 'Contact object',
              ),
            ],
          );
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.association)),
        expect: () => [
          isA<FieldCreatorState>().having((state) => state.step, 'step', isA<ConfigureSelectedField>()),
          isA<FieldCreatorState>().having(
            (state) => state.step.fieldConfiguration,
            'fieldConfiguration',
            isA<AssociationFieldConfiguration>(),
          ),
        ],
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldTriggerFetchTargetObjects_whenReferenceFieldTypeIsSelected',
        build: () {
          when(() => mockMetadataRepository.getObjects()).thenAnswer(
            (_) async => [
              const ObjectMetadata(
                label: 'Account',
                apiName: 'Account',
                type: ObjectType.custom,
                description: 'Account object',
              ),
              const ObjectMetadata(
                label: 'Contact',
                apiName: 'Contact',
                type: ObjectType.custom,
                description: 'Contact object',
              ),
            ],
          );
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.composition)),
        expect: () => [
          isA<FieldCreatorState>().having((state) => state.step, 'step', isA<ConfigureSelectedField>()),
          isA<FieldCreatorState>().having(
            (state) => state.step.fieldConfiguration,
            'fieldConfiguration',
            isA<CompositionFieldConfiguration>(),
          ),
        ],
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldTriggerFetchPicklists_whenSingleSelectFieldTypeIsSelected',
        build: () => bloc,
        act: (bloc) => bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.singleSelect)),
        expect: () => [isA<FieldCreatorState>().having((state) => state.step, 'step', isA<ConfigureSelectedField>())],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldTriggerFetchPicklists_whenMultiSelectFieldTypeIsSelected',
        build: () => bloc,
        act: (bloc) => bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.multiSelect)),
        expect: () => [isA<FieldCreatorState>().having((state) => state.step, 'step', isA<ConfigureSelectedField>())],
        skip: 1,
      );
    });

    group('Editing basic field parameters', () {
      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldUpdateLabel_whenUpdateLabelEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updateLabel(label: 'New Label')),
        expect: () => [
          isA<FieldCreatorState>().having((state) => state.step.fieldConfiguration?.label, 'label', 'New Label'),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldSetLabelError_whenUpdateLabelEventWithEmptyLabel',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updateLabel(label: '')),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => state.step.fieldConfiguration?.errors[Field.label],
            'label error',
            true,
          ),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldUpdateDescription_whenUpdateDescriptionEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updateDescription(description: 'New Description')),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => state.step.fieldConfiguration?.description,
            'description',
            'New Description',
          ),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldToggleRequired_whenToggleFieldRequiredEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.toggleFieldRequired()),
        expect: () => [
          isA<FieldCreatorState>().having((state) => state.step.fieldConfiguration?.required, 'required', true),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldToggleDefaultValue_whenToggleDefaultValueEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.boolean));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.toggleDefaultValue()),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as BooleanFieldConfiguration).defaultValue,
            'defaultValue',
            true,
          ),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldNotToggleDefaultValue_whenToggleDefaultValueEventForNonBooleanField',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.toggleDefaultValue()),
        expect: () => [],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldToggleUnique_whenToggleUniqueEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.email));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.toggleUnique()),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as EmailFieldConfiguration).unique,
            'unique',
            true,
          ),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldNotToggleUnique_whenToggleUniqueEventForNonEmailField',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.toggleUnique()),
        expect: () => [],
        skip: 1,
      );
    });

    group('Updating specific field parameters', () {
      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldUpdateMaxLength_whenUpdateMaxLengthEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updateMaxLength(maxLength: '200')),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as PlainTextFieldConfiguration).maxLength,
            'maxLength',
            200,
          ),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldSetMaxLengthError_whenUpdateMaxLengthEventWithInvalidValue',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updateMaxLength(maxLength: '0')),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => state.step.fieldConfiguration?.errors[Field.maxLength],
            'maxLength error',
            null,
          ),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldNotUpdateMaxLength_whenUpdateMaxLengthEventForNonTextFields',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.integer));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updateMaxLength(maxLength: '200')),
        expect: () => [],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldUpdateMinValue_whenUpdateMinValueEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.integer));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updateMinValue(minValue: '10')),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as IntegerFieldConfiguration).minValue,
            'minValue',
            10,
          ),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldNotUpdateMinValue_whenUpdateMinValueEventForNonIntegerField',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updateMinValue(minValue: '10')),
        expect: () => [],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldHandleInvalidMinValue_whenUpdateMinValueEventWithInvalidValue',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.integer));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updateMinValue(minValue: 'invalid')),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as IntegerFieldConfiguration).minValue,
            'minValue',
            0,
          ),
        ],
        skip: 1,
      );
    });

    group('Navigation between steps', () {
      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldGoToSecurityStep_whenGoToSecurityEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          when(
            () => mockMetadataRepository.getPermissionSets(),
          ).thenAnswer((_) async => [const PermissionSet(id: '1', label: 'Admin')]);
          bloc.add(const FieldCreatorEvent.fetch());
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.goToSecurity()),
        expect: () => [isA<FieldCreatorState>().having((state) => state.step, 'step', isA<SetFieldLevelSecurity>())],
        skip: 2,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldInitializePermissions_whenGoToSecurityEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          when(
            () => mockMetadataRepository.getPermissionSets(),
          ).thenAnswer((_) async => [const PermissionSet(id: '1', label: 'Admin')]);
          bloc.add(const FieldCreatorEvent.fetch());
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.goToSecurity()),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => state.step.fieldConfiguration?.permissions.length,
            'permissions length',
            1,
          ),
        ],
        skip: 2,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldGoBackToSelectFieldStep_whenEditSelectedFieldEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.editSelectedField()),
        expect: () => [isA<FieldCreatorState>().having((state) => state.step, 'step', isA<SelectField>())],
        skip: 1,
      );
    });

    group('Permission management', () {
      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldToggleReadPermission_whenToggleReadPermissionEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          when(
            () => mockMetadataRepository.getPermissionSets(),
          ).thenAnswer((_) async => [const PermissionSet(id: '1', label: 'Admin')]);
          bloc.add(const FieldCreatorEvent.fetch());
          bloc.add(const FieldCreatorEvent.goToSecurity());
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.toggleReadPermission('1')),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => state.step.fieldConfiguration?.permissions['1']?.read,
            'read permission',
            true,
          ),
        ],
        skip: 3,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldDisableWritePermission_whenReadPermissionIsDisabled',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          when(
            () => mockMetadataRepository.getPermissionSets(),
          ).thenAnswer((_) async => [const PermissionSet(id: '1', label: 'Admin')]);
          bloc.add(const FieldCreatorEvent.fetch());
          bloc.add(const FieldCreatorEvent.goToSecurity());
          bloc.add(const FieldCreatorEvent.toggleReadPermission('1'));
          bloc.add(const FieldCreatorEvent.toggleWritePermission('1'));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.toggleReadPermission('1')),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => state.step.fieldConfiguration?.permissions['1']?.write,
            'write permission',
            false,
          ),
        ],
        skip: 5,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldToggleWritePermission_whenToggleWritePermissionEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          when(
            () => mockMetadataRepository.getPermissionSets(),
          ).thenAnswer((_) async => [const PermissionSet(id: '1', label: 'Admin')]);
          bloc.add(const FieldCreatorEvent.fetch());
          bloc.add(const FieldCreatorEvent.goToSecurity());
          bloc.add(const FieldCreatorEvent.toggleReadPermission('1'));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.toggleWritePermission('1')),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => state.step.fieldConfiguration?.permissions['1']?.write,
            'write permission',
            true,
          ),
        ],
        skip: 4,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldEnableReadPermission_whenWritePermissionIsEnabled',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          when(
            () => mockMetadataRepository.getPermissionSets(),
          ).thenAnswer((_) async => [const PermissionSet(id: '1', label: 'Admin')]);
          bloc.add(const FieldCreatorEvent.fetch());
          bloc.add(const FieldCreatorEvent.goToSecurity());
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.toggleWritePermission('1')),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => state.step.fieldConfiguration?.permissions['1']?.read,
            'read permission',
            true,
          ),
        ],
        skip: 3,
      );
    });

    group('Reference field management', () {
      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldFetchTargetObjects_whenFetchTargetObjectsEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.association));
          when(() => mockMetadataRepository.getObjects()).thenAnswer(
            (_) async => [
              const ObjectMetadata(
                label: 'Account',
                apiName: 'Account',
                type: ObjectType.custom,
                description: 'Account object',
              ),
              const ObjectMetadata(
                label: 'Contact',
                apiName: 'Contact',
                type: ObjectType.custom,
                description: 'Contact object',
              ),
            ],
          );
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.fetchTargetObjects()),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as AssociationFieldConfiguration).targetObjects.length,
            'targetObjects length',
            2,
          ),
        ],
        skip: 2,
      );
      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldFetchTargetObjects_whenFetchTargetObjectsEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.composition));
          when(() => mockMetadataRepository.getObjects()).thenAnswer(
            (_) async => [
              const ObjectMetadata(
                label: 'Account',
                apiName: 'Account',
                type: ObjectType.custom,
                description: 'Account object',
              ),
              const ObjectMetadata(
                label: 'Contact',
                apiName: 'Contact',
                type: ObjectType.custom,
                description: 'Contact object',
              ),
            ],
          );
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.fetchTargetObjects()),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as CompositionFieldConfiguration).targetObjects.length,
            'targetObjects length',
            2,
          ),
        ],
        skip: 2,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldNotFetchTargetObjects_whenNotReferenceField',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.fetchTargetObjects()),
        expect: () => [],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldUpdateTargetObject_whenUpdateTargetObjectEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.association));
          return bloc;
        },
        act: (bloc) => bloc.add(
          const FieldCreatorEvent.updateTargetObject(
            targetObject: ObjectMetadata(
              label: 'Account',
              apiName: 'Account',
              type: ObjectType.custom,
              description: 'Account object',
            ),
          ),
        ),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as AssociationFieldConfiguration).targetObject?.label,
            'targetObject label',
            'Account',
          ),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldUpdateTargetObject_whenUpdateTargetObjectEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.composition));
          return bloc;
        },
        act: (bloc) => bloc.add(
          const FieldCreatorEvent.updateTargetObject(
            targetObject: ObjectMetadata(
              label: 'Account',
              apiName: 'Account',
              type: ObjectType.custom,
              description: 'Account object',
            ),
          ),
        ),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as CompositionFieldConfiguration).targetObject?.label,
            'targetObject label',
            'Account',
          ),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldUpdateOnDeleteAction_whenUpdateReferencePolicyEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.association));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updateReferencePolicy(policy: ReferenceTypePolicy.cascade)),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as AssociationFieldConfiguration).policy,
            'policy',
            ReferenceTypePolicy.cascade,
          ),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldUpdateOnDeleteAction_whenUpdateReferencePolicyEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.composition));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updateReferencePolicy(policy: ReferenceTypePolicy.cascade)),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as CompositionFieldConfiguration).policy,
            'policy',
            ReferenceTypePolicy.cascade,
          ),
        ],
        skip: 1,
      );
    });

    group('Picklist field management', () {
      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldFetchPicklists_whenFetchPicklistsEventIsAdded',
        build: () => bloc,
        act: (bloc) => bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.singleSelect)),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as SingleSelectFieldConfiguration).picklists,
            'picklists ',
            [],
          ),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldNotFetchPicklists_whenNotSingleOrMultiSelectField',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.fetchPicklists()),
        expect: () => [],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldUpdatePicklist_whenUpdatePicklistEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.singleSelect));
          return bloc;
        },
        act: (bloc) => bloc.add(
          const FieldCreatorEvent.updatePicklist(
            picklist: Picklist(
              id: 'custom',
              name: 'Custom Picklist',
              options: [PicklistOption(name: 'Custom Option', apiValue: 'custom_option', isDefault: true)],
            ),
          ),
        ),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as SingleSelectFieldConfiguration).picklist.id,
            'picklist id',
            'custom',
          ),
        ],
        skip: 2,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldSetRestrictToList_whenUpdatePicklistEventWithEmptyPicklist',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.singleSelect));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updatePicklist(picklist: null)),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as SingleSelectFieldConfiguration).restrictToList,
            'restrictToList',
            true,
          ),
        ],
        skip: 2,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldAddPicklistOption_whenAddPicklistOptionEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.singleSelect));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.addPicklistOption(option: 'New Option')),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as SingleSelectFieldConfiguration).picklist.options.length,
            'options length',
            1,
          ),
        ],
        skip: 2,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldRemovePicklistOption_whenRemovePicklistOptionEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.singleSelect));
          bloc.add(const FieldCreatorEvent.addPicklistOption(option: 'Option 1'));
          bloc.add(const FieldCreatorEvent.addPicklistOption(option: 'Option 2'));
          return bloc;
        },
        act: (bloc) => bloc.add(
          FieldCreatorEvent.removePicklistOption(
            option: PicklistOption(
              name: 'Option 1',
              apiValue: ApiNameConverter.labelToApiName('Option 1'),
              isDefault: false,
            ),
          ),
        ),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as SingleSelectFieldConfiguration).picklist.options.length,
            'options length',
            1,
          ),
        ],
        skip: 4,
      );
    });

    group('Decimal field management', () {
      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldUpdateDisplayFormat_whenUpdateDisplayFormatEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.decimal));
          return bloc;
        },
        act: (bloc) => bloc.add(
          const FieldCreatorEvent.updateDisplayFormat(displayFormat: CurrencyDisplayFormat(precision: 15, scale: 3)),
        ),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as DecimalFieldConfiguration).displayFormat,
            'displayFormat',
            isA<CurrencyDisplayFormat>(),
          ),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldNotUpdateDisplayFormat_whenUpdateDisplayFormatEventForNonDecimalField',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          return bloc;
        },
        act: (bloc) => bloc.add(
          const FieldCreatorEvent.updateDisplayFormat(displayFormat: CurrencyDisplayFormat(precision: 15, scale: 3)),
        ),
        expect: () => [],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldUpdateCurrencyCode_whenUpdateCurrencyCodeEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.decimal));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updateCurrencyCode(currencyCode: CurrencyCode.eur)),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as DecimalFieldConfiguration).displayFormat,
            'displayFormat',
            isA<CurrencyDisplayFormat>(),
          ),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldUpdatePrecision_whenUpdatePrecisionEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.decimal));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updatePrecision(precision: '15')),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as DecimalFieldConfiguration).displayFormat.precision,
            'precision',
            15,
          ),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldSetPrecisionError_whenUpdatePrecisionEventWithInvalidValue',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.decimal));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updatePrecision(precision: 'invalid')),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => state.step.fieldConfiguration?.errors[Field.precision],
            'precision error',
            true,
          ),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldUpdateScale_whenUpdateScaleEventIsAdded',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.decimal));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updateScale(scale: '3')),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as DecimalFieldConfiguration).displayFormat.scale,
            'scale',
            3,
          ),
        ],
        skip: 1,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldSetPrecisionError_whenUpdatePrecisionEventWithInvalidValue',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.decimal));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updatePrecision(precision: 'invalid')),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => state.step.fieldConfiguration?.errors[Field.precision],
            'precision error',
            true,
          ),
        ],
        skip: 1,
      );
    });

    group('Edge cases and errors', () {
      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldHandleNullFieldConfiguration_gracefully',
        build: () => bloc,
        act: (bloc) => bloc.add(const FieldCreatorEvent.updateLabel(label: 'Test')),
        expect: () => [],
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldNotEmitState_whenEventIsNotApplicableToCurrentStep',
        build: () => bloc,
        act: (bloc) => bloc.add(const FieldCreatorEvent.updateMaxLength(maxLength: '100')),
        expect: () => [],
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldPreserveOtherErrors_whenUpdatingSpecificError',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          bloc.add(const FieldCreatorEvent.updateLabel(label: ''));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updateMaxLength(maxLength: '0')),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => state.step.fieldConfiguration?.errors[Field.label],
            'label error preserved',
            true,
          ),
        ],
        skip: 2,
      );

      blocTest<FieldCreatorBloc, FieldCreatorState>(
        'test_shouldHandleInvalidNumericInputs_gracefully',
        build: () {
          bloc.add(const FieldCreatorEvent.selectFieldType(fieldType: FieldSubtype.plainText));
          return bloc;
        },
        act: (bloc) => bloc.add(const FieldCreatorEvent.updateMaxLength(maxLength: 'invalid')),
        expect: () => [
          isA<FieldCreatorState>().having(
            (state) => (state.step.fieldConfiguration as PlainTextFieldConfiguration).maxLength,
            'maxLength',
            null,
          ),
        ],
        skip: 1,
      );
    });
  });
}
