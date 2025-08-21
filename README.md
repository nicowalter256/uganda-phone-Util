# Uganda Phone Utils

A comprehensive Dart library for validating and working with Uganda mobile phone numbers. Supports MTN, Airtel, and Lyca Mobile number formats with robust validation and formatting capabilities.

## Features

- ✅ **Phone Number Validation**: Validate Uganda mobile numbers for MTN, Airtel, and Lyca
- 🏢 **Operator Identification**: Identify the mobile network operator from a phone number
- 📞 **Number Formatting**: Convert between local (07...) and international (+256...) formats
- 🔢 **Subscriber Number Extraction**: Extract the subscriber number from a phone number
- 🔄 **Flexible Input**: Accept numbers in various formats (with spaces, dashes, parentheses)
- 🛡️ **Error Handling**: Robust error handling for invalid numbers

## Supported Operators

| Operator               | Prefixes                               | Example    |
| ---------------------- | -------------------------------------- | ---------- |
| **MTN Uganda**         | 70, 71, 72, 73, 74, 75, 76, 77, 78, 79 | 0701234567 |
| **Airtel Uganda**      | 30, 31, 32, 33, 34, 35, 36, 37, 38, 39 | 0301234567 |
| **Lyca Mobile Uganda** | 80, 81, 82, 83, 84, 85, 86, 87, 88, 89 | 0801234567 |

## Getting Started

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  uganda_phone_utils: ^1.0.0
```

## Usage

### Basic Validation

```dart
import 'package:uganda_phone_utils/uganda_phone_utils.dart';

void main() {
  // Validate a phone number
  bool isValid = UgandaPhoneUtils.isValidUgandaMobileNumber('0701234567');
  print(isValid); // true

  // Check if it's an MTN number
  bool isMtn = UgandaPhoneUtils.isMtnNumber('0701234567');
  print(isMtn); // true

  // Check if it's an Airtel number
  bool isAirtel = UgandaPhoneUtils.isAirtelNumber('0301234567');
  print(isAirtel); // true

  // Check if it's a Lyca number
  bool isLyca = UgandaPhoneUtils.isLycaNumber('0801234567');
  print(isLyca); // true
}
```

### Operator Identification

```dart
// Get the mobile operator
UgandaMobileOperator operator = UgandaPhoneUtils.getMobileOperator('0701234567');
print(operator); // UgandaMobileOperator.mtn

// Get operator name as string
String operatorName = UgandaPhoneUtils.getOperatorName(operator);
print(operatorName); // "MTN Uganda"
```

### Number Formatting

```dart
// Convert local format to international
String international = UgandaPhoneUtils.formatToInternational('0701234567');
print(international); // "+256701234567"

// Convert international format to local
String local = UgandaPhoneUtils.formatToLocal('+256701234567');
print(local); // "0701234567"
```

### Subscriber Number Extraction

```dart
// Extract subscriber number (last 7 digits)
String subscriber = UgandaPhoneUtils.getSubscriberNumber('0701234567');
print(subscriber); // "1234567"
```

### Flexible Input Formats

The library accepts phone numbers in various formats:

```dart
// All these formats are valid
UgandaPhoneUtils.isValidUgandaMobileNumber('0701234567');     // Local format
UgandaPhoneUtils.isValidUgandaMobileNumber('+256701234567');  // International with +
UgandaPhoneUtils.isValidUgandaMobileNumber('256701234567');   // International without +
UgandaPhoneUtils.isValidUgandaMobileNumber('070 123 4567');   // With spaces
UgandaPhoneUtils.isValidUgandaMobileNumber('070-123-4567');   // With dashes
UgandaPhoneUtils.isValidUgandaMobileNumber('(070) 123-4567'); // With parentheses
```

### Error Handling

```dart
// Invalid numbers return false or null
bool isValid = UgandaPhoneUtils.isValidUgandaMobileNumber('0601234567');
print(isValid); // false

String? formatted = UgandaPhoneUtils.formatToInternational('0601234567');
print(formatted); // null

UgandaMobileOperator operator = UgandaPhoneUtils.getMobileOperator('0601234567');
print(operator); // UgandaMobileOperator.unknown
```

## API Reference

### UgandaPhoneUtils

#### Static Methods

- `isValidUgandaMobileNumber(String phoneNumber)` → `bool`

  - Validates if a phone number is a valid Uganda mobile number

- `getMobileOperator(String phoneNumber)` → `UgandaMobileOperator`

  - Identifies the mobile operator for a given phone number

- `isMtnNumber(String phoneNumber)` → `bool`

  - Checks if a number belongs to MTN Uganda

- `isAirtelNumber(String phoneNumber)` → `bool`

  - Checks if a number belongs to Airtel Uganda

- `isLycaNumber(String phoneNumber)` → `bool`

  - Checks if a number belongs to Lyca Mobile Uganda

- `formatToInternational(String phoneNumber)` → `String?`

  - Formats a number to international format (+256...)

- `formatToLocal(String phoneNumber)` → `String?`

  - Formats a number to local format (07...)

- `getSubscriberNumber(String phoneNumber)` → `String?`

  - Extracts the subscriber number (last 7 digits)

- `getOperatorPrefixes(UgandaMobileOperator operator)` → `List<String>`

  - Gets all valid prefixes for a specific operator

- `getOperatorName(UgandaMobileOperator operator)` → `String`
  - Gets the operator name as a string

#### Constants

- `countryCode` → `String` (value: "+256")
- `countryCodeWithoutPlus` → `String` (value: "256")
- `mtnPrefixes` → `List<String>` (MTN Uganda prefixes)
- `airtelPrefixes` → `List<String>` (Airtel Uganda prefixes)
- `lycaPrefixes` → `List<String>` (Lyca Mobile Uganda prefixes)

### UgandaMobileOperator Enum

- `mtn` - MTN Uganda
- `airtel` - Airtel Uganda
- `lyca` - Lyca Mobile Uganda
- `unknown` - Unknown or invalid operator

## Testing

Run the tests to verify the functionality:

```bash
dart test
```

## Example

See the `example/` directory for a complete usage example:

```bash
dart run example/uganda_phone_utils_example.dart
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Additional Information

For more information about Uganda phone number formats and regulations, visit the Uganda Communications Commission (UCC) website.
