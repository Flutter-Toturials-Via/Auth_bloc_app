import 'dart:async';

import 'package:authentication_repository/authentication_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  AuthenticationBloc({required AuthenticationRepository authRepository})
    : _authenticationRepository = authRepository,
      super(AuthenticationInitial()) {
    on<AuthenticationStatusChanged>(_onAuthStatusChange);
    on<AuthenticationLogout>(_onLogout);

    _userSubscription = _authenticationRepository.user.listen((user) {
      print('auht changed');
      add(AuthenticationStatusChanged(user));
    });
  }
  @override
  void onChange(Change<AuthenticationState> change) {
    print(change);
    super.onChange(change);
  }

  final AuthenticationRepository _authenticationRepository;
  late StreamSubscription<User> _userSubscription;

  void _onAuthStatusChange(
    AuthenticationStatusChanged event,
    Emitter<AuthenticationState> emit,
  ) {
    emit(event.user.isNotEmpty ? Authenticated(event.user) : UnAuthenticated());
  }

  Future<void> _onLogout(
    AuthenticationLogout event,
    Emitter<AuthenticationState> emit,
  ) async {
    await _authenticationRepository.logOut();
    emit(UnAuthenticated());
  }

  @override
  Future<void> close() {
    _userSubscription.cancel();
    return super.close();
  }
}
