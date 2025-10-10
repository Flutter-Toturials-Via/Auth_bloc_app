import 'package:auth_bloc/login/bloc/login_bloc.dart';
import 'package:auth_bloc/login/bloc/models/models.dart';
import 'package:authentication_repository/authentication_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginBloc(
        authenticationRepository: context.read<AuthenticationRepository>(),
      ),
      child: LoginFormView(),
    );
  }
}

class LoginFormView extends StatelessWidget {
  const LoginFormView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<LoginBloc>();
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          BlocBuilder<LoginBloc, LoginState>(
            bloc: bloc,
            builder: (context, state) {
              return TextField(
                decoration: InputDecoration(
                  errorText: state.email.displayError?.text,
                  label: Text('Email'),
                  hintStyle: TextStyle(color: Colors.white70),
                  hint: Text('Please enter your email...'),
                ),
                onChanged: (value) {
                  bloc.add(LoginEmailChanged(value));
                },
              );
            },
          ),
          const SizedBox(height: 8),
          BlocBuilder<LoginBloc, LoginState>(
            builder: (context, state) {
              return TextField(
                decoration: InputDecoration(
                  label: Text('Password'),
                  hintStyle: TextStyle(color: Colors.white70),
                  hint: Text('Please enter your password...'),
                  errorText: state.password.displayError?.text,
                ),

                onChanged: (value) {
                  bloc.add(LoginPasswordChanged(value));
                },
              );
            },
          ),
          const SizedBox(height: 8),
          BlocBuilder<LoginBloc, LoginState>(
            builder: (context, state) {
              return FilledButton(
                onPressed: () {
                  bloc.add(LoginSubmitted());
                },
                child: state.submitStatus == FormzSubmissionStatus.inProgress
                    ? Text('Loading ...')
                    : Text('Submit'),
              );
            },
          ),
          const SizedBox(height: 8),
          BlocBuilder<LoginBloc, LoginState>(
            builder: (context, state) => Center(
              child: state.errorMessage != null
                  ? Text('${state.errorMessage}')
                  : const SizedBox(),
            ),
          ),
          BlocBuilder<LoginBloc, LoginState>(
            builder: (context, state) => state.submitStatus.isSuccess
                ? Text('successfull!!', style: TextStyle(color: Colors.black))
                : const SizedBox(),
          ),
        ],
      ),
    );
  }
}
