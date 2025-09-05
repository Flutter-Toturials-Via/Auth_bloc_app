import 'package:formz/formz.dart';

enum PasswordValidationError { emtpy, tooShort }

class Password extends FormzInput<String, PasswordValidationError> {
  const Password.pure([super.value = '']) : super.pure();

  const Password.dirty([super.value = '']) : super.dirty();

  @override
  PasswordValidationError? validator(String? value) {
    if (value?.isEmpty ?? true) return PasswordValidationError.emtpy;
    return (value!.length >= 6) ? null : PasswordValidationError.tooShort;
  }
}

extension PasswordValidationErrorX on PasswordValidationError {
  String get text {
    switch (this) {
      case PasswordValidationError.emtpy:
        return 'Please Enter Your Password';
      case PasswordValidationError.tooShort:
        return 'Please Enter a Longer Password';
    }
  }
}
