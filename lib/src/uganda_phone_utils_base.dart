/// Uganda Phone Number Utilities
///
/// Provides validation and utilities for Uganda mobile phone numbers
/// supporting MTN, Airtel, and Lyca mobile networks.
library;

/// Enum representing different mobile network operators in Uganda
enum UgandaMobileOperator { mtn, airtel, lyca, unknown }

/// Main class for Uganda phone number validation and utilities
class UgandaPhoneUtils {
  /// Uganda country code
  static const String countryCode = '+256';

  /// Uganda country code without plus
  static const String countryCodeWithoutPlus = '256';

  /// MTN Uganda number prefixes
  static const List<String> mtnPrefixes = [
    '70',
    '71',
    '72',
    '73',
    '74',
    '75',
    '76',
    '77',
    '78',
    '79',
  ];

  /// Airtel Uganda number prefixes
  static const List<String> airtelPrefixes = [
    '30',
    '31',
    '32',
    '33',
    '34',
    '35',
    '36',
    '37',
    '38',
    '39',
  ];

  /// Lyca Mobile Uganda number prefixes
  static const List<String> lycaPrefixes = [
    '80',
    '81',
    '82',
    '83',
    '84',
    '85',
    '86',
    '87',
    '88',
    '89',
  ];

  /// Validates if a phone number is a valid Uganda mobile number
  ///
  /// [phoneNumber] can be in various formats:
  /// - 0701234567 (local format)
  /// - +256701234567 (international format)
  /// - 256701234567 (international format without plus)
  ///
  /// Returns true if the number is valid, false otherwise
  static bool isValidUgandaMobileNumber(String phoneNumber) {
    final normalizedNumber = _normalizeNumber(phoneNumber);
    if (normalizedNumber == null) return false;

    // Check if it's a valid Uganda mobile number length (9 digits after country code)
    if (normalizedNumber.length != 12) return false;

    // Check if it starts with Uganda country code
    if (!normalizedNumber.startsWith(countryCodeWithoutPlus)) return false;

    // Extract the prefix (first 2 digits after country code)
    final prefix = normalizedNumber.substring(3, 5);

    // Check if prefix belongs to any known operator
    return mtnPrefixes.contains(prefix) ||
        airtelPrefixes.contains(prefix) ||
        lycaPrefixes.contains(prefix);
  }

  /// Identifies the mobile operator for a given phone number
  ///
  /// Returns [UgandaMobileOperator] enum value or [UgandaMobileOperator.unknown]
  /// if the operator cannot be determined
  static UgandaMobileOperator getMobileOperator(String phoneNumber) {
    final normalizedNumber = _normalizeNumber(phoneNumber);
    if (normalizedNumber == null) return UgandaMobileOperator.unknown;

    if (normalizedNumber.length != 12) return UgandaMobileOperator.unknown;
    if (!normalizedNumber.startsWith(countryCodeWithoutPlus))
      return UgandaMobileOperator.unknown;

    final prefix = normalizedNumber.substring(3, 5);

    if (mtnPrefixes.contains(prefix)) return UgandaMobileOperator.mtn;
    if (airtelPrefixes.contains(prefix)) return UgandaMobileOperator.airtel;
    if (lycaPrefixes.contains(prefix)) return UgandaMobileOperator.lyca;

    return UgandaMobileOperator.unknown;
  }

  /// Validates if a phone number belongs to MTN Uganda
  static bool isMtnNumber(String phoneNumber) {
    return getMobileOperator(phoneNumber) == UgandaMobileOperator.mtn;
  }

  /// Validates if a phone number belongs to Airtel Uganda
  static bool isAirtelNumber(String phoneNumber) {
    return getMobileOperator(phoneNumber) == UgandaMobileOperator.airtel;
  }

  /// Validates if a phone number belongs to Lyca Mobile Uganda
  static bool isLycaNumber(String phoneNumber) {
    return getMobileOperator(phoneNumber) == UgandaMobileOperator.lyca;
  }

  /// Formats a phone number to international format (+256...)
  ///
  /// Returns null if the number cannot be formatted
  static String? formatToInternational(String phoneNumber) {
    final normalizedNumber = _normalizeNumber(phoneNumber);
    if (normalizedNumber == null) return null;

    if (!isValidUgandaMobileNumber(phoneNumber)) return null;

    return '+$normalizedNumber';
  }

  /// Formats a phone number to local format (07...)
  ///
  /// Returns null if the number cannot be formatted
  static String? formatToLocal(String phoneNumber) {
    final normalizedNumber = _normalizeNumber(phoneNumber);
    if (normalizedNumber == null) return null;

    if (!isValidUgandaMobileNumber(phoneNumber)) return null;

    // Remove country code and add 0 prefix
    return '0${normalizedNumber.substring(3)}';
  }

  /// Extracts the subscriber number (last 7 digits) from a phone number
  ///
  /// Returns null if the number is invalid
  static String? getSubscriberNumber(String phoneNumber) {
    final normalizedNumber = _normalizeNumber(phoneNumber);
    if (normalizedNumber == null) return null;

    if (!isValidUgandaMobileNumber(phoneNumber)) return null;

    return normalizedNumber.substring(5);
  }

  /// Normalizes a phone number to a standard format (256...)
  ///
  /// Handles various input formats:
  /// - Removes spaces, dashes, parentheses
  /// - Handles +256, 256, 07, 0 prefixes
  /// - Returns null if the number cannot be normalized
  static String? _normalizeNumber(String phoneNumber) {
    if (phoneNumber.isEmpty) return null;

    // Remove all non-digit characters except +
    String cleaned = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');

    // Handle different formats
    if (cleaned.startsWith('+256')) {
      // International format with +
      return cleaned.substring(1); // Remove + and return 256...
    } else if (cleaned.startsWith('256')) {
      // International format without +
      return cleaned;
    } else if (cleaned.startsWith('0') && cleaned.length == 10) {
      // Local format (07...)
      return '256${cleaned.substring(1)}';
    } else if (cleaned.length == 9) {
      // Local format without 0 (7...)
      return '256$cleaned';
    }

    return null;
  }

  /// Gets all valid prefixes for a specific operator
  static List<String> getOperatorPrefixes(UgandaMobileOperator operator) {
    switch (operator) {
      case UgandaMobileOperator.mtn:
        return List.from(mtnPrefixes);
      case UgandaMobileOperator.airtel:
        return List.from(airtelPrefixes);
      case UgandaMobileOperator.lyca:
        return List.from(lycaPrefixes);
      case UgandaMobileOperator.unknown:
        return [];
    }
  }

  /// Gets the operator name as a string
  static String getOperatorName(UgandaMobileOperator operator) {
    switch (operator) {
      case UgandaMobileOperator.mtn:
        return 'MTN Uganda';
      case UgandaMobileOperator.airtel:
        return 'Airtel Uganda';
      case UgandaMobileOperator.lyca:
        return 'Lyca Mobile Uganda';
      case UgandaMobileOperator.unknown:
        return 'Unknown';
    }
  }
}
