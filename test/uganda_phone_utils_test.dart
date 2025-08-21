import 'package:uganda_phone_utils/uganda_phone_utils.dart';
import 'package:test/test.dart';

void main() {
  group('UgandaPhoneUtils - MTN Numbers', () {
    test('should validate MTN numbers in local format', () {
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0701234567'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0712345678'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0723456789'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0734567890'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0745678901'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0756789012'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0767890123'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0778901234'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0789012345'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0790123456'), isTrue);
    });

    test('should validate MTN numbers in international format', () {
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('+256701234567'),
        isTrue,
      );
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('256701234567'),
        isTrue,
      );
    });

    test('should identify MTN operator correctly', () {
      expect(
        UgandaPhoneUtils.getMobileOperator('0701234567'),
        equals(UgandaMobileOperator.mtn),
      );
      expect(
        UgandaPhoneUtils.getMobileOperator('+256701234567'),
        equals(UgandaMobileOperator.mtn),
      );
      expect(UgandaPhoneUtils.isMtnNumber('0701234567'), isTrue);
      expect(UgandaPhoneUtils.isMtnNumber('+256701234567'), isTrue);
    });
  });

  group('UgandaPhoneUtils - Airtel Numbers', () {
    test('should validate Airtel numbers in local format', () {
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0301234567'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0312345678'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0323456789'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0334567890'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0345678901'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0356789012'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0367890123'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0378901234'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0389012345'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0390123456'), isTrue);
    });

    test('should validate Airtel numbers in international format', () {
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('+256301234567'),
        isTrue,
      );
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('256301234567'),
        isTrue,
      );
    });

    test('should identify Airtel operator correctly', () {
      expect(
        UgandaPhoneUtils.getMobileOperator('0301234567'),
        equals(UgandaMobileOperator.airtel),
      );
      expect(
        UgandaPhoneUtils.getMobileOperator('+256301234567'),
        equals(UgandaMobileOperator.airtel),
      );
      expect(UgandaPhoneUtils.isAirtelNumber('0301234567'), isTrue);
      expect(UgandaPhoneUtils.isAirtelNumber('+256301234567'), isTrue);
    });
  });

  group('UgandaPhoneUtils - Lyca Numbers', () {
    test('should validate Lyca numbers in local format', () {
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0801234567'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0812345678'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0823456789'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0834567890'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0845678901'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0856789012'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0867890123'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0878901234'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0889012345'), isTrue);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('0890123456'), isTrue);
    });

    test('should validate Lyca numbers in international format', () {
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('+256801234567'),
        isTrue,
      );
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('256801234567'),
        isTrue,
      );
    });

    test('should identify Lyca operator correctly', () {
      expect(
        UgandaPhoneUtils.getMobileOperator('0801234567'),
        equals(UgandaMobileOperator.lyca),
      );
      expect(
        UgandaPhoneUtils.getMobileOperator('+256801234567'),
        equals(UgandaMobileOperator.lyca),
      );
      expect(UgandaPhoneUtils.isLycaNumber('0801234567'), isTrue);
      expect(UgandaPhoneUtils.isLycaNumber('+256801234567'), isTrue);
    });
  });

  group('UgandaPhoneUtils - Invalid Numbers', () {
    test('should reject invalid number formats', () {
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber(''), isFalse);
      expect(UgandaPhoneUtils.isValidUgandaMobileNumber('123'), isFalse);
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('070123456'),
        isFalse,
      ); // Too short
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('07012345678'),
        isFalse,
      ); // Too long
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('0601234567'),
        isFalse,
      ); // Invalid prefix
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('0901234567'),
        isFalse,
      ); // Invalid prefix
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('+1234567890'),
        isFalse,
      ); // Wrong country
    });

    test('should return unknown for invalid operators', () {
      expect(
        UgandaPhoneUtils.getMobileOperator('0601234567'),
        equals(UgandaMobileOperator.unknown),
      );
      expect(
        UgandaPhoneUtils.getMobileOperator('0901234567'),
        equals(UgandaMobileOperator.unknown),
      );
      expect(
        UgandaPhoneUtils.getMobileOperator(''),
        equals(UgandaMobileOperator.unknown),
      );
    });
  });

  group('UgandaPhoneUtils - Number Formatting', () {
    test('should format to international format', () {
      expect(
        UgandaPhoneUtils.formatToInternational('0701234567'),
        equals('+256701234567'),
      );
      expect(
        UgandaPhoneUtils.formatToInternational('0301234567'),
        equals('+256301234567'),
      );
      expect(
        UgandaPhoneUtils.formatToInternational('0801234567'),
        equals('+256801234567'),
      );
      expect(
        UgandaPhoneUtils.formatToInternational('+256701234567'),
        equals('+256701234567'),
      );
      expect(
        UgandaPhoneUtils.formatToInternational('256701234567'),
        equals('+256701234567'),
      );
    });

    test('should format to local format', () {
      expect(
        UgandaPhoneUtils.formatToLocal('+256701234567'),
        equals('0701234567'),
      );
      expect(
        UgandaPhoneUtils.formatToLocal('256701234567'),
        equals('0701234567'),
      );
      expect(
        UgandaPhoneUtils.formatToLocal('0701234567'),
        equals('0701234567'),
      );
    });

    test('should return null for invalid formatting', () {
      expect(UgandaPhoneUtils.formatToInternational('0601234567'), isNull);
      expect(UgandaPhoneUtils.formatToLocal('0601234567'), isNull);
      expect(UgandaPhoneUtils.formatToInternational(''), isNull);
      expect(UgandaPhoneUtils.formatToLocal(''), isNull);
    });
  });

  group('UgandaPhoneUtils - Subscriber Number', () {
    test('should extract subscriber number correctly', () {
      expect(
        UgandaPhoneUtils.getSubscriberNumber('0701234567'),
        equals('1234567'),
      );
      expect(
        UgandaPhoneUtils.getSubscriberNumber('+256701234567'),
        equals('1234567'),
      );
      expect(
        UgandaPhoneUtils.getSubscriberNumber('256701234567'),
        equals('1234567'),
      );
    });

    test('should return null for invalid subscriber number extraction', () {
      expect(UgandaPhoneUtils.getSubscriberNumber('0601234567'), isNull);
      expect(UgandaPhoneUtils.getSubscriberNumber(''), isNull);
    });
  });

  group('UgandaPhoneUtils - Operator Utilities', () {
    test('should get operator prefixes correctly', () {
      expect(
        UgandaPhoneUtils.getOperatorPrefixes(UgandaMobileOperator.mtn),
        contains('70'),
      );
      expect(
        UgandaPhoneUtils.getOperatorPrefixes(UgandaMobileOperator.mtn),
        contains('79'),
      );
      expect(
        UgandaPhoneUtils.getOperatorPrefixes(UgandaMobileOperator.airtel),
        contains('30'),
      );
      expect(
        UgandaPhoneUtils.getOperatorPrefixes(UgandaMobileOperator.airtel),
        contains('39'),
      );
      expect(
        UgandaPhoneUtils.getOperatorPrefixes(UgandaMobileOperator.lyca),
        contains('80'),
      );
      expect(
        UgandaPhoneUtils.getOperatorPrefixes(UgandaMobileOperator.lyca),
        contains('89'),
      );
      expect(
        UgandaPhoneUtils.getOperatorPrefixes(UgandaMobileOperator.unknown),
        isEmpty,
      );
    });

    test('should get operator names correctly', () {
      expect(
        UgandaPhoneUtils.getOperatorName(UgandaMobileOperator.mtn),
        equals('MTN Uganda'),
      );
      expect(
        UgandaPhoneUtils.getOperatorName(UgandaMobileOperator.airtel),
        equals('Airtel Uganda'),
      );
      expect(
        UgandaPhoneUtils.getOperatorName(UgandaMobileOperator.lyca),
        equals('Lyca Mobile Uganda'),
      );
      expect(
        UgandaPhoneUtils.getOperatorName(UgandaMobileOperator.unknown),
        equals('Unknown'),
      );
    });
  });

  group('UgandaPhoneUtils - Number Normalization', () {
    test('should handle numbers with spaces and special characters', () {
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('070 123 4567'),
        isTrue,
      );
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('070-123-4567'),
        isTrue,
      );
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('(070) 123-4567'),
        isTrue,
      );
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('+256 701 234 567'),
        isTrue,
      );
    });

    test('should handle different input formats', () {
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('701234567'),
        isTrue,
      ); // Without 0
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('0701234567'),
        isTrue,
      ); // With 0
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('256701234567'),
        isTrue,
      ); // Without +
      expect(
        UgandaPhoneUtils.isValidUgandaMobileNumber('+256701234567'),
        isTrue,
      ); // With +
    });
  });

  group('UgandaPhoneUtils - Constants', () {
    test('should have correct country codes', () {
      expect(UgandaPhoneUtils.countryCode, equals('+256'));
      expect(UgandaPhoneUtils.countryCodeWithoutPlus, equals('256'));
    });

    test('should have correct prefix lists', () {
      expect(UgandaPhoneUtils.mtnPrefixes.length, equals(10));
      expect(UgandaPhoneUtils.airtelPrefixes.length, equals(10));
      expect(UgandaPhoneUtils.lycaPrefixes.length, equals(10));
    });
  });
}
