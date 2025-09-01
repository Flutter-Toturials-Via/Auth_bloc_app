import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/models.dart';

/// {@template authentication_failure}
/// Exception thrown when authentication fails
/// {@endtemplate}
class AuthenticationFailure implements Exception {
  /// {@macro authentication_failure}
  const AuthenticationFailure([
    this.message = 'An unknown authentication error occurred.',
  ]);

  /// The associated error message.
  final String message;
}

/// {@template authentication_repository}
/// Repository which manages user authentication.
/// This is a mock implementation for educational purposes.
/// {@endtemplate}
class AuthenticationRepository {
  /// {@macro authentication_repository}
  AuthenticationRepository();

  final _controller = StreamController<User>.broadcast();

  /// Stream of [User] which will emit the current user when
  /// the authentication state changes.
  Stream<User> get user => _controller.stream;

  /// Returns the current cached user.
  /// Defaults to [User.empty] if there is no cached user.
  Future<User> get currentUser async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('user_id');
    final userEmail = prefs.getString('user_email');
    final userName = prefs.getString('user_name');

    if (userId != null && userEmail != null && userName != null) {
      return User(id: userId, email: userEmail, name: userName);
    }
    return User.empty;
  }

  /// Creates a new user with the provided [email] and [password].
  /// 
  /// This is a mock implementation that accepts any email/password combination
  /// for educational purposes.
  Future<void> signUp({
    required String email,
    required String password,
  }) async {
    await Future.delayed(
      const Duration(milliseconds: 300),
      () => throw AuthenticationFailure('Sign up not implemented in this demo'),
    );
  }

  /// Signs in with the provided [email] and [password].
  /// 
  /// This is a mock implementation that accepts:
  /// - email: test@example.com
  /// - password: password123
  Future<void> logIn({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    // Mock authentication - in real app, this would call an API
    if (email == 'test@example.com' && password == 'password123') {
      final user = User(
        id: '1',
        email: email,
        name: 'John Doe',
      );
      
      // Save user to local storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_id', user.id);
      await prefs.setString('user_email', user.email);
      await prefs.setString('user_name', user.name);
      
      _controller.add(user);
    } else {
      throw const AuthenticationFailure('Invalid email or password');
    }
  }

  /// Signs out the current user which will emit
  /// [User.empty] on the [user] Stream.
  Future<void> logOut() async {
    // Clear user from local storage
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_id');
    await prefs.remove('user_email');
    await prefs.remove('user_name');
    
    _controller.add(User.empty);
  }

  /// Dispose of the controller when done
  void dispose() => _controller.close();
}
