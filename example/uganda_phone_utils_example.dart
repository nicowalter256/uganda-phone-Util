import 'package:uganda_phone_utils/uganda_phone_utils.dart';

void main() {
  print('🇺🇬 Uganda Phone Number Validation Examples\n');

  // Example phone numbers for different operators
  final mtnNumber = '0701234567';
  final airtelNumber = '0301234567';
  final lycaNumber = '0801234567';
  final invalidNumber = '0601234567';

  // Basic validation
  print('📱 Basic Validation:');
  print(
    'MTN Number ($mtnNumber): ${UgandaPhoneUtils.isValidUgandaMobileNumber(mtnNumber)}',
  );
  print(
    'Airtel Number ($airtelNumber): ${UgandaPhoneUtils.isValidUgandaMobileNumber(airtelNumber)}',
  );
  print(
    'Lyca Number ($lycaNumber): ${UgandaPhoneUtils.isValidUgandaMobileNumber(lycaNumber)}',
  );
  print(
    'Invalid Number ($invalidNumber): ${UgandaPhoneUtils.isValidUgandaMobileNumber(invalidNumber)}',
  );
  print('');

  // Operator identification
  print('🏢 Operator Identification:');
  print(
    'MTN Number: ${UgandaPhoneUtils.getOperatorName(UgandaPhoneUtils.getMobileOperator(mtnNumber))}',
  );
  print(
    'Airtel Number: ${UgandaPhoneUtils.getOperatorName(UgandaPhoneUtils.getMobileOperator(airtelNumber))}',
  );
  print(
    'Lyca Number: ${UgandaPhoneUtils.getOperatorName(UgandaPhoneUtils.getMobileOperator(lycaNumber))}',
  );
  print('');

  // Specific operator validation
  print('✅ Specific Operator Validation:');
  print('Is MTN: ${UgandaPhoneUtils.isMtnNumber(mtnNumber)}');
  print('Is Airtel: ${UgandaPhoneUtils.isAirtelNumber(airtelNumber)}');
  print('Is Lyca: ${UgandaPhoneUtils.isLycaNumber(lycaNumber)}');
  print('');

  // Number formatting
  print('📞 Number Formatting:');
  print('Local to International:');
  print('  $mtnNumber → ${UgandaPhoneUtils.formatToInternational(mtnNumber)}');
  print(
    '  $airtelNumber → ${UgandaPhoneUtils.formatToInternational(airtelNumber)}',
  );
  print(
    '  $lycaNumber → ${UgandaPhoneUtils.formatToInternational(lycaNumber)}',
  );
  print('');

  print('International to Local:');
  final internationalMtn = '+256701234567';
  final internationalAirtel = '+256301234567';
  final internationalLyca = '+256801234567';
  print(
    '  $internationalMtn → ${UgandaPhoneUtils.formatToLocal(internationalMtn)}',
  );
  print(
    '  $internationalAirtel → ${UgandaPhoneUtils.formatToLocal(internationalAirtel)}',
  );
  print(
    '  $internationalLyca → ${UgandaPhoneUtils.formatToLocal(internationalLyca)}',
  );
  print('');

  // Subscriber number extraction
  print('🔢 Subscriber Number Extraction:');
  print('MTN: ${UgandaPhoneUtils.getSubscriberNumber(mtnNumber)}');
  print('Airtel: ${UgandaPhoneUtils.getSubscriberNumber(airtelNumber)}');
  print('Lyca: ${UgandaPhoneUtils.getSubscriberNumber(lycaNumber)}');
  print('');

  // Different input formats
  print('🔄 Different Input Formats:');
  final formats = [
    '0701234567', // Local format
    '+256701234567', // International with +
    '256701234567', // International without +
    '070 123 4567', // With spaces
    '070-123-4567', // With dashes
    '(070) 123-4567', // With parentheses
  ];

  for (final format in formats) {
    final isValid = UgandaPhoneUtils.isValidUgandaMobileNumber(format);
    final operator = UgandaPhoneUtils.getOperatorName(
      UgandaPhoneUtils.getMobileOperator(format),
    );
    print('  $format → Valid: $isValid, Operator: $operator');
  }
  print('');

  // Operator prefixes
  print('📋 Available Operator Prefixes:');
  print(
    'MTN: ${UgandaPhoneUtils.getOperatorPrefixes(UgandaMobileOperator.mtn)}',
  );
  print(
    'Airtel: ${UgandaPhoneUtils.getOperatorPrefixes(UgandaMobileOperator.airtel)}',
  );
  print(
    'Lyca: ${UgandaPhoneUtils.getOperatorPrefixes(UgandaMobileOperator.lyca)}',
  );
  print('');

  // Error handling examples
  print('❌ Error Handling Examples:');
  final invalidNumbers = [
    '', // Empty string
    '123', // Too short
    '07012345678', // Too long
    '0601234567', // Invalid prefix
    '+1234567890', // Wrong country code
  ];

  for (final invalid in invalidNumbers) {
    final isValid = UgandaPhoneUtils.isValidUgandaMobileNumber(invalid);
    final operator = UgandaPhoneUtils.getOperatorName(
      UgandaPhoneUtils.getMobileOperator(invalid),
    );
    final formatted = UgandaPhoneUtils.formatToInternational(invalid);
    print(
      '  "$invalid" → Valid: $isValid, Operator: $operator, Formatted: $formatted',
    );
  }
}
