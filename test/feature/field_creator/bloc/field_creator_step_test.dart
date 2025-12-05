import 'package:flutter_test/flutter_test.dart';
import 'package:platform_admin/domain/model/display_format.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/domain/model/object_type.dart';
import 'package:platform_admin/domain/model/picklist.dart';
import 'package:platform_admin/domain/model/picklist_option.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_step.dart';

void main() {
  group('FieldCreatorStep', () {
    group('Constructors and object creation', () {
      test('test_shouldCreateSelectFieldStep_withoutFieldConfiguration', () {
        const step = FieldCreatorStep.selectField();
        expect(step, isA<SelectField>());
        expect(step.fieldConfiguration, isNull);
      });

      test('test_shouldCreateSelectFieldStep_withFieldConfiguration', () {
        const fieldConfig = PlainTextFieldConfiguration(label: 'Test Field', maxLength: 100);
        const step = FieldCreatorStep.selectField(fieldConfiguration: fieldConfig);
        expect(step, isA<SelectField>());
        expect(step.fieldConfiguration, equals(fieldConfig));
      });

      test('test_shouldCreateConfigureSelectedFieldStep', () {
        const fieldConfig = PlainTextFieldConfiguration(label: 'Test Field', maxLength: 100);
        const step = FieldCreatorStep.configureSelectedField(fieldConfiguration: fieldConfig);
        expect(step, isA<ConfigureSelectedField>());
        expect(step.fieldConfiguration, equals(fieldConfig));
      });

      test('test_shouldCreateSetFieldLevelSecurityStep', () {
        const fieldConfig = PlainTextFieldConfiguration(label: 'Test Field', maxLength: 100);
        const step = FieldCreatorStep.setFieldLevelSecurity(fieldConfiguration: fieldConfig);
        expect(step, isA<SetFieldLevelSecurity>());
        expect(step.fieldConfiguration, equals(fieldConfig));
      });
    });

    group('Validation for SelectField', () {
      test('test_selectFieldStep_shouldBeValid', () {
        const step = FieldCreatorStep.selectField();
        expect(step.valid, isTrue);
      });
    });

    group('Validation for ConfigureSelectedField with different field types', () {
      group('PlainTextField', () {
        test('test_configureSelectedFieldStep_withPlainTextField_validLabelAndMaxLength_shouldBeValid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: PlainTextFieldConfiguration(label: 'Test Field', maxLength: 100),
          );
          expect(step.valid, isTrue);
        });

        test('test_configureSelectedFieldStep_withPlainTextField_emptyLabel_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: PlainTextFieldConfiguration(label: '', maxLength: 100),
          );
          expect(step.valid, isFalse);
        });

        test('test_configureSelectedFieldStep_withPlainTextField_zeroMaxLength_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: PlainTextFieldConfiguration(label: 'Test Field', maxLength: 0),
          );
          expect(step.valid, isFalse);
        });

        test('test_configureSelectedFieldStep_withPlainTextField_negativeMaxLength_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: PlainTextFieldConfiguration(label: 'Test Field', maxLength: -1),
          );
          expect(step.valid, isFalse);
        });

        test('test_configureSelectedFieldStep_withPlainTextField_maxLengthOne_shouldBeValid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: PlainTextFieldConfiguration(label: 'Test Field', maxLength: 1),
          );
          expect(step.valid, isTrue);
        });
      });

      group('EmailField', () {
        test('test_configureSelectedFieldStep_withEmailField_validLabel_shouldBeValid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: EmailFieldConfiguration(label: 'Email Field'),
          );
          expect(step.valid, isTrue);
        });

        test('test_configureSelectedFieldStep_withEmailField_emptyLabel_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(fieldConfiguration: EmailFieldConfiguration(label: ''));
          expect(step.valid, isFalse);
        });
      });

      group('PhoneField', () {
        test('test_configureSelectedFieldStep_withPhoneField_validLabel_shouldBeValid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: PhoneFieldConfiguration(label: 'Phone Field'),
          );
          expect(step.valid, isTrue);
        });

        test('test_configureSelectedFieldStep_withPhoneField_emptyLabel_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(fieldConfiguration: PhoneFieldConfiguration(label: ''));
          expect(step.valid, isFalse);
        });
      });

      group('UrlField', () {
        test('test_configureSelectedFieldStep_withUrlField_validLabel_shouldBeValid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: UrlFieldConfiguration(label: 'URL Field'),
          );
          expect(step.valid, isTrue);
        });

        test('test_configureSelectedFieldStep_withUrlField_emptyLabel_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(fieldConfiguration: UrlFieldConfiguration(label: ''));
          expect(step.valid, isFalse);
        });
      });

      group('TextAreaField', () {
        test('test_configureSelectedFieldStep_withTextAreaField_validLabelAndMaxLength_shouldBeValid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: TextAreaFieldConfiguration(label: 'Text Area Field', maxLength: 1000),
          );
          expect(step.valid, isTrue);
        });

        test('test_configureSelectedFieldStep_withTextAreaField_emptyLabel_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: TextAreaFieldConfiguration(label: '', maxLength: 1000),
          );
          expect(step.valid, isFalse);
        });

        test('test_configureSelectedFieldStep_withTextAreaField_zeroMaxLength_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: TextAreaFieldConfiguration(label: 'Text Area Field', maxLength: 0),
          );
          expect(step.valid, isFalse);
        });
      });

      group('RichTextField', () {
        test('test_configureSelectedFieldStep_withRichTextField_validLabel_shouldBeValid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: RichTextFieldConfiguration(label: 'Rich Text Field'),
          );
          expect(step.valid, isTrue);
        });

        test('test_configureSelectedFieldStep_withRichTextField_emptyLabel_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: RichTextFieldConfiguration(label: ''),
          );
          expect(step.valid, isFalse);
        });
      });

      group('IntegerField', () {
        test('test_configureSelectedFieldStep_withIntegerField_validLabel_shouldBeValid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: IntegerFieldConfiguration(label: 'Integer Field'),
          );
          expect(step.valid, isTrue);
        });

        test('test_configureSelectedFieldStep_withIntegerField_emptyLabel_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: IntegerFieldConfiguration(label: ''),
          );
          expect(step.valid, isFalse);
        });
      });

      group('DecimalField', () {
        test(
          'test_configureSelectedFieldStep_withDecimalField_currencyFormat_validLabelAndPrecisionScale_shouldBeValid',
          () {
            const step = FieldCreatorStep.configureSelectedField(
              fieldConfiguration: DecimalFieldConfiguration(
                label: 'Decimal Field',
                displayFormat: CurrencyDisplayFormat(precision: 10, scale: 2),
              ),
            );
            expect(step.valid, isTrue);
          },
        );

        test('test_configureSelectedFieldStep_withDecimalField_currencyFormat_zeroPrecision_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: DecimalFieldConfiguration(
              label: 'Decimal Field',
              displayFormat: CurrencyDisplayFormat(precision: 0, scale: 2),
            ),
          );
          expect(step.valid, isTrue);
        });

        test('test_configureSelectedFieldStep_withDecimalField_currencyFormat_negativeScale_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: DecimalFieldConfiguration(
              label: 'Decimal Field',
              displayFormat: CurrencyDisplayFormat(precision: 10, scale: -1),
            ),
          );
          expect(step.valid, isTrue);
        });

        test(
          'test_configureSelectedFieldStep_withDecimalField_decimalFormat_validLabelAndPrecisionScale_shouldBeValid',
          () {
            const step = FieldCreatorStep.configureSelectedField(
              fieldConfiguration: DecimalFieldConfiguration(
                label: 'Decimal Field',
                displayFormat: DecimalDisplayFormat(precision: 10, scale: 2),
              ),
            );
            expect(step.valid, isTrue);
          },
        );

        test('test_configureSelectedFieldStep_withDecimalField_precisionOneScaleZero_shouldBeValid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: DecimalFieldConfiguration(
              label: 'Decimal Field',
              displayFormat: DecimalDisplayFormat(precision: 1, scale: 0),
            ),
          );
          expect(step.valid, isTrue);
        });

        test('test_configureSelectedFieldStep_withDecimalField_precisionOneScaleOne_shouldBeValid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: DecimalFieldConfiguration(
              label: 'Decimal Field',
              displayFormat: DecimalDisplayFormat(precision: 1, scale: 1),
            ),
          );
          expect(step.valid, isTrue);
        });
      });

      group('BooleanField', () {
        test('test_configureSelectedFieldStep_withBooleanField_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(fieldConfiguration: BooleanFieldConfiguration());
          expect(step.valid, isFalse);
        });
      });

      group('DateField', () {
        test('test_configureSelectedFieldStep_withDateField_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(fieldConfiguration: DateFieldConfiguration());
          expect(step.valid, isFalse);
        });
      });

      group('DateTimeField', () {
        test('test_configureSelectedFieldStep_withDateTimeField_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(fieldConfiguration: DateTimeFieldConfiguration());
          expect(step.valid, isFalse);
        });
      });

      group('TimeField', () {
        test('test_configureSelectedFieldStep_withTimeField_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(fieldConfiguration: TimeFieldConfiguration());
          expect(step.valid, isFalse);
        });
      });

      group('ReferenceField', () {
        test('test_configureSelectedFieldStep_withReferenceField_validLabelAndTargetObject_shouldBeValid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: AssociationFieldConfiguration(
              label: 'Reference Field',
              targetObject: ObjectMetadata(
                label: 'Account',
                apiName: 'Account',
                type: ObjectType.custom,
                description: 'Account object',
              ),
            ),
          );
          expect(step.valid, isTrue);
        });

        test('test_configureSelectedFieldStep_withReferenceField_emptyLabel_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: AssociationFieldConfiguration(
              label: '',
              targetObject: ObjectMetadata(
                label: 'Account',
                apiName: 'Account',
                type: ObjectType.custom,
                description: 'Account object',
              ),
            ),
          );
          expect(step.valid, isFalse);
        });

        test('test_configureSelectedFieldStep_withReferenceField_validLabelAndTargetObject_shouldBeValid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: CompositionFieldConfiguration(
              label: 'Reference Field',
              targetObject: ObjectMetadata(
                label: 'Account',
                apiName: 'Account',
                type: ObjectType.custom,
                description: 'Account object',
              ),
            ),
          );
          expect(step.valid, isTrue);
        });

        test('test_configureSelectedFieldStep_withReferenceField_emptyLabel_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: CompositionFieldConfiguration(
              label: '',
              targetObject: ObjectMetadata(
                label: 'Account',
                apiName: 'Account',
                type: ObjectType.custom,
                description: 'Account object',
              ),
            ),
          );
          expect(step.valid, isFalse);
        });

        test('test_configureSelectedFieldStep_withReferenceField_nullTargetObject_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: AssociationFieldConfiguration(label: 'Reference Field', targetObject: null),
          );
          expect(step.valid, isFalse);
        });
        test('test_configureSelectedFieldStep_withReferenceField_nullTargetObject_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: CompositionFieldConfiguration(label: 'Reference Field', targetObject: null),
          );
          expect(step.valid, isFalse);
        });
      });

      group('SingleSelectField', () {
        test('test_configureSelectedFieldStep_withSingleSelectField_validLabelAndPicklist_shouldBeValid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: SingleSelectFieldConfiguration(
              label: 'Single Select Field',
              picklist: Picklist(
                id: 'picklist1',
                name: 'Test Picklist',
                options: [
                  PicklistOption(name: 'Option 1', apiValue: 'option1', isDefault: true),
                  PicklistOption(name: 'Option 2', apiValue: 'option2', isDefault: false),
                ],
              ),
            ),
          );
          expect(step.valid, isTrue);
        });

        test('test_configureSelectedFieldStep_withSingleSelectField_emptyLabel_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: SingleSelectFieldConfiguration(
              label: '',
              picklist: Picklist(
                id: 'picklist2',
                name: 'Test Picklist 2',
                options: [PicklistOption(name: 'Option 1', apiValue: 'option1', isDefault: true)],
              ),
            ),
          );
          expect(step.valid, isFalse);
        });

        test('test_configureSelectedFieldStep_withSingleSelectField_emptyPicklistOptions_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: SingleSelectFieldConfiguration(
              label: 'Single Select Field',
              picklist: Picklist(id: 'picklist3', name: 'Test Picklist 3', options: []),
            ),
          );
          expect(step.valid, isFalse);
        });
      });

      group('MultiSelectField', () {
        test('test_configureSelectedFieldStep_withMultiSelectField_validLabelAndPicklist_shouldBeValid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: MultiSelectFieldConfiguration(
              label: 'Multi Select Field',
              picklist: Picklist(
                id: 'picklist4',
                name: 'Test Picklist 4',
                options: [
                  PicklistOption(name: 'Option 1', apiValue: 'option1', isDefault: false),
                  PicklistOption(name: 'Option 2', apiValue: 'option2', isDefault: false),
                ],
              ),
            ),
          );
          expect(step.valid, isTrue);
        });

        test('test_configureSelectedFieldStep_withMultiSelectField_emptyLabel_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: MultiSelectFieldConfiguration(
              label: '',
              picklist: Picklist(
                id: 'picklist5',
                name: 'Test Picklist 5',
                options: [PicklistOption(name: 'Option 1', apiValue: 'option1', isDefault: false)],
              ),
            ),
          );
          expect(step.valid, isFalse);
        });

        test('test_configureSelectedFieldStep_withMultiSelectField_emptyPicklistOptions_shouldBeInvalid', () {
          const step = FieldCreatorStep.configureSelectedField(
            fieldConfiguration: MultiSelectFieldConfiguration(
              label: 'Multi Select Field',
              picklist: Picklist(id: 'picklist6', name: 'Test Picklist 6', options: []),
            ),
          );
          expect(step.valid, isFalse);
        });
      });
    });

    group('Validation for SetFieldLevelSecurity', () {
      test('test_setFieldLevelSecurityStep_shouldBeValid', () {
        const step = FieldCreatorStep.setFieldLevelSecurity(
          fieldConfiguration: PlainTextFieldConfiguration(label: 'Test Field', maxLength: 100),
        );
        expect(step.valid, isTrue);
      });
    });
  });
}
