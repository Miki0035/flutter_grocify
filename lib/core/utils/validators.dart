final class GValidator {
  static String? notNull(String fieldName, String? value) {
    if (value != null && value.isNotEmpty) return null;
    return "$fieldName can't be empty";
  }

  static String? isWholeNumber(String fieldName, String? value) {
    final notEmpty = notNull(fieldName, value);
    if (notEmpty != null) return notEmpty;
    final isWholeNumber = int.tryParse(value!.trim());
    if (isWholeNumber == null) return "$fieldName must be a whole number";
    return null;
  }
}
