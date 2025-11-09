/// Input validators
class Validators {
  Validators._();

  /// Validate text length
  static String? validateTextLength(String? value, int maxLength) {
    if (value == null || value.isEmpty) {
      return null; // Allow empty text
    }
    if (value.length > maxLength) {
      return 'Text must be less than $maxLength characters';
    }
    return null;
  }

  /// Validate required field
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }
}

