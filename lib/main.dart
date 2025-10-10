import 'package:auth_bloc/app.dart';
import 'package:authentication_repository/authentication_repository.dart';
import 'package:flutter/material.dart';

void main() {
  final authenticationRepository = AuthenticationRepository();
  runApp(App(authenticationRepository: authenticationRepository));
}
