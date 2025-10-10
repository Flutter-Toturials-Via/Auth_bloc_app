part of 'authentication_bloc.dart';

abstract class AuthenticationState extends Equatable {
  const AuthenticationState();

  @override
  List<Object> get props => [];
}

class AuthenticationInitial extends AuthenticationState {}

class Authenticated extends AuthenticationState {
  const Authenticated(this.user);
  final User user;

  @override
  List<Object> get props => [user];
}

class UnAuthenticated extends AuthenticationState {}
