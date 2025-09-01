import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc()
    : super(
        const LoginState(
          email: '',
          password: '',
          submitStatus: ApiStatus.inital,
        ),
      ) {
    on<LoginEmailChanged>(_onChangeChange);
    on<LoginPasswordChanged>(_onChangePassword);
    on<LoginSubmitted>(_onSubmit);
  }

  void _onChangeChange(LoginEmailChanged event, Emitter<LoginState> emit) {
    final cleanEmail = event.email.trim();

    //validating the email

    emit(state.copyWith(email: cleanEmail));
  }

  void _onChangePassword(LoginPasswordChanged event, Emitter<LoginState> emit) {
    emit(state.copyWith(password: event.password));
  }

  Future<void> _onSubmit(LoginSubmitted event, Emitter<LoginState> emit) async {
    if (state.email.isNotEmpty && state.password.isNotEmpty) {
      try {
        emit(state.copyWith(submitStatus: ApiStatus.pending)); //-> loading
        //call api and get results
        //await ---> api call

        emit(state.copyWith(submitStatus: ApiStatus.success));
        //
      } catch (_) {
        final mockError = 'error message from api';
        emit(
          state.copyWith(
            errorMessage: mockError,
            submitStatus: ApiStatus.failed,
          ),
        );
      }
    }
  }
}
