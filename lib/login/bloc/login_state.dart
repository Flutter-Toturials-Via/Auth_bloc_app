part of 'login_bloc.dart';

enum ApiStatus { inital, pending, failed, success }

class LoginState extends Equatable {
  const LoginState({
    required this.email,
    required this.password,
    required this.submitStatus,
    this.errorMessage,
  });

  final String email;
  final String password;
  final ApiStatus submitStatus;
  final String? errorMessage;

  @override
  List<Object?> get props => [email, password];

  LoginState copyWith({
    String? email,
    String? password,
    String? errorMessage,
    ApiStatus? submitStatus,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      errorMessage: errorMessage ?? this.errorMessage,
      submitStatus: submitStatus ?? this.submitStatus,
    );
  }
}
