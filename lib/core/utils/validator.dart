class Validator {
  Validator._();

  static String? requiredField(String? value) {
    if (value == null || value.trim().isEmpty) return 'This field is required';
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) return 'Email is required';
    final valid = RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value.trim());
    return valid ? null : 'Enter a valid email';
  }

  static String? password(String? value) {
    if (value == null || value.length < 4) {
      return 'Password must contain at least 4 characters';
    }
    return null;
  }
}
