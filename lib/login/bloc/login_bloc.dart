import 'package:auth_bloc/login/bloc/models/models.dart';
import 'package:authentication_repository/authentication_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc({required AuthenticationRepository authenticationRepository})
    : _authenticationRepository = authenticationRepository,
      super(
        LoginState(
          email: Email.pure(''),
          password: Password.pure(''),
          submitStatus: FormzSubmissionStatus.initial,
        ),
      ) {
    on<LoginEmailChanged>(_onEmailChange);
    on<LoginPasswordChanged>(_onChangePassword);
    on<LoginSubmitted>(_onSubmit);
  }
  final AuthenticationRepository _authenticationRepository;

  @override
  void onChange(Change<LoginState> change) {
    super.onChange(change);
    print(change);
    print('is valid:');
    print(change.nextState.isValid);
  }

  void _validate_form() => Formz.validate([state.email, state.password]);

  void _onEmailChange(LoginEmailChanged event, Emitter<LoginState> emit) {
    final email = Email.dirty(event.email);

    emit(
      state.copyWith(
        email: email,
        isValid: Formz.validate([email, state.password]),
      ),
    );
  }

  void _onChangePassword(LoginPasswordChanged event, Emitter<LoginState> emit) {
    final password = Password.dirty(event.password);

    emit(
      state.copyWith(
        password: password,
        isValid: Formz.validate([state.email, password]),
      ),
    );
  }

  Future<void> _onSubmit(LoginSubmitted event, Emitter<LoginState> emit) async {
    if (state.submitStatus.isInProgress) {
      return;
    }
    if (state.isValid) {
      emit(
        state.copyWith(submitStatus: FormzSubmissionStatus.inProgress),
      ); //-> loading
      try {
        //call api and get results
        //await ---> api call
        await _authenticationRepository.logIn(
          email: state.email.value,
          password: state.password.value,
        );

        emit(
          state.copyWith(
            submitStatus: FormzSubmissionStatus.success,
            errorMessage: '',
          ),
        );
      } on AuthenticationFailure catch (e) {
        emit(
          state.copyWith(
            submitStatus: FormzSubmissionStatus.failure,
            errorMessage: e.message,
          ),
        );
      } catch (_) {
        emit(
          state.copyWith(
            errorMessage: 'unexpected error',
            submitStatus: FormzSubmissionStatus.failure,
          ),
        );
        // }
      }
    }
  }
}
