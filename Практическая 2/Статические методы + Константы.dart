void main() {
  print(PasswordValidator.validate('Pass1234')); // true
  print(PasswordValidator.validate('short'));    // false
  print(PasswordValidator.validate('NoDigits!')); // false
}

class PasswordValidator {
  static const int minLength = 8;
  static final RegExp hasDigit = RegExp(r'\d');

  static bool validate(String pwd) => pwd.length >= minLength && hasDigit.hasMatch(pwd);
}