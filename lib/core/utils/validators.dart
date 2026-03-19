import 'package:roam/core/constants/app_constants.dart';

/// Input validation utilities.
abstract final class Validators {
  /// Validates an E.164 phone number format.
  static bool isValidPhone(String phone) {
    return RegExp(r'^\+[1-9]\d{1,14}$').hasMatch(phone);
  }

  /// Validates a first name: 1-20 characters, letters and spaces only.
  static bool isValidName(String name) {
    if (name.isEmpty || name.length > AppConstants.maxFirstNameLength) {
      return false;
    }
    return RegExp(r'^[a-zA-Z\s]+$').hasMatch(name);
  }

  /// Validates that the vibe count does not exceed the maximum.
  static bool isValidVibeCount(int count) {
    return count >= 0 && count <= AppConstants.maxVibes;
  }

  /// Validates an event name: 1-32 characters.
  static bool isValidEventName(String name) {
    return name.isNotEmpty && name.length <= AppConstants.maxEventNameLength;
  }

  /// Validates a message: 1-2000 characters.
  static bool isValidMessage(String message) {
    return message.isNotEmpty &&
        message.length <= AppConstants.maxMessageLength;
  }
}
