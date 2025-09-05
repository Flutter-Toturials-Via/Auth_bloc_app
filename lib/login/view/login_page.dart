import 'package:auth_bloc/login/view/widgets/login_form.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            color: Colors.lightBlue,
            // .....
          ),
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Welcome to login page",
                  style: TextStyle(fontSize: 24, color: Colors.white),
                ),
                const SizedBox(height: 8),
                const Text('please Sing in'),

                LoginForm(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
