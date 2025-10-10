part of 'login_bloc.dart';

class LoginState extends Equatable {
  const LoginState({
    required this.email,
    required this.password,
    this.isValid = false,
    required this.submitStatus,
    this.errorMessage,
  });

  final Email email;
  final Password password;
  final bool isValid;
  final FormzSubmissionStatus submitStatus;
  final String? errorMessage;

  @override
  List<Object?> get props => [
    email,
    password,
    submitStatus,
    isValid,
    errorMessage,
  ];

  LoginState copyWith({
    Email? email,
    Password? password,
    String? errorMessage,
    FormzSubmissionStatus? submitStatus,
    bool? isValid,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      errorMessage: errorMessage ?? this.errorMessage,
      submitStatus: submitStatus ?? this.submitStatus,
      isValid: isValid ?? this.isValid,
    );
  }
}
