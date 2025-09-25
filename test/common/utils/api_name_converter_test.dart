import 'package:flutter_test/flutter_test.dart';
import 'package:platform_admin/common/utils/api_name_converter.dart';

void main() {
  group('ApiNameConverter', () {
    group('labelToApiName', () {
      test('test_shouldConvertSimpleLabel_toValidApiName', () {
        const label = 'Simple Field';
        const expected = 'simple_field__c';

        final result = ApiNameConverter.labelToApiName(label);

        expect(result, equals(expected));
      });

      test('test_shouldConvertLabelWithSpecialCharacters_toValidApiName', () {
        const label = 'Field (Special)!';
        const expected = 'field_lp_special_rp_bang__c';

        final result = ApiNameConverter.labelToApiName(label);

        expect(result, equals(expected));
      });

      test('test_shouldAddPrefix_whenLabelStartsWithNumber', () {
        const label = '123 Field';
        const expected = 'f_123_field__c';

        final result = ApiNameConverter.labelToApiName(label);

        expect(result, equals(expected));
      });

      test('test_shouldUseCustomPrefixAndSuffix_whenProvided', () {
        const label = 'Custom Field';
        const expected = 'custom_field__custom';

        final result = ApiNameConverter.labelToApiName(label, prefix: '', suffix: '__custom');

        expect(result, equals(expected));
      });

      test('test_shouldTruncateAndAddHash_whenLabelIsTooLong', () {
        const label =
            'This is an extremely long field name that should definitely exceed the maximum length allowed for API names in Salesforce and similar systems';

        final result = ApiNameConverter.labelToApiName(label);

        final base = result.substring(0, 50);
        final hash = ApiNameConverter.shortHash(label);

        expect(result.length, lessThanOrEqualTo(63));
        expect(result.endsWith('__c'), isTrue);
        expect(result, '${base}_${hash}__c');
      });

      test('test_shouldTransliterateCyrillicCharacters_toLatinEquivalents', () {
        const label = 'Поле Тесту';
        const expected = 'pole_testu__c';

        final result = ApiNameConverter.labelToApiName(label);

        expect(result, equals(expected));
      });

      test('test_shouldHandleEmptyString_returnSuffix', () {
        const label = '';
        const expected = 'f___c';

        final result = ApiNameConverter.labelToApiName(label);

        expect(result, equals(expected));
      });
    });

    group('transliterate', () {
      test('test_shouldTransliterateUkrainianCharacters_toLatinEquivalents', () {
        const input = 'Україна';
        const expected = 'Ukrayina';

        final result = ApiNameConverter.transliterate(input);

        expect(result, equals(expected));
      });

      test('test_shouldTransliterateRussianCharacters_toLatinEquivalents', () {
        const input = 'Россия';
        const expected = 'Rossyya';

        final result = ApiNameConverter.transliterate(input);

        expect(result, equals(expected));
      });

      test('test_shouldPreserveCase_whenTransliterating', () {
        const input = 'ПрИвІт';
        const expected = 'PrYvIt';

        final result = ApiNameConverter.transliterate(input);

        expect(result, equals(expected));
      });

      test('test_shouldHandleEmptyString_returnEmptyString', () {
        const input = '';

        final result = ApiNameConverter.transliterate(input);

        expect(result, isEmpty);
      });
    });

    group('replaceSpecialChars', () {
      test('test_shouldReplaceBrackets_withNamedEquivalents', () {
        const input = 'Field (in brackets)';
        const expected = 'Field____lp_in___brackets_rp_';

        final result = ApiNameConverter.replaceSpecialChars(input);

        expect(result, equals(expected));
      });

      test('test_shouldReplaceSpaces_withUnderscores', () {
        const input = 'Field with spaces';
        const expected = 'Field___with___spaces';

        final result = ApiNameConverter.replaceSpecialChars(input);

        expect(result, equals(expected));
      });

      test('test_shouldReplaceUnknownCharacters_withUnicodeRepresentation', () {
        const input = 'Field€';
        const expected = 'Field_u20ac_';

        final result = ApiNameConverter.replaceSpecialChars(input);

        expect(result, equals(expected));
      });

      test('test_shouldHandleEmptyString_returnEmptyString', () {
        const input = '';

        final result = ApiNameConverter.replaceSpecialChars(input);

        expect(result, isEmpty);
      });
    });

    group('shortHash', () {
      test('test_shouldGenerateConsistentHash_forSameInput', () {
        const input = 'This is a long string that needs to be hashed';

        final result1 = ApiNameConverter.shortHash(input);
        final result2 = ApiNameConverter.shortHash(input);

        expect(result1, equals(result2));
        expect(result1.length, equals(8));
      });

      test('test_shouldGenerateDifferentHash_forDifferentInputs', () {
        const input1 = 'First string';
        const input2 = 'Second string';

        final result1 = ApiNameConverter.shortHash(input1);
        final result2 = ApiNameConverter.shortHash(input2);

        expect(result1, isNot(equals(result2)));
      });
    });
  });
}
