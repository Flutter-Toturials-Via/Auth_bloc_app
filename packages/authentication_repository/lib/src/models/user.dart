import 'package:equatable/equatable.dart';

/// User model representing a logged-in user
class User extends Equatable {
  const User({
    required this.id,
    required this.email,
    required this.name,
  });

  /// Unique identifier for the user
  final String id;
  
  /// User's email address
  final String email;
  
  /// User's display name
  final String name;

  /// Empty user which represents an unauthenticated user.
  static const empty = User(id: '', email: '', name: '');

  /// Convenience getter to determine whether the current user is empty.
  bool get isEmpty => this == User.empty;

  /// Convenience getter to determine whether the current user is not empty.
  bool get isNotEmpty => this != User.empty;

  @override
  List<Object> get props => [id, email, name];
}
