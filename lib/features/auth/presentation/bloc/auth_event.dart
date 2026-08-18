part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

final class AuthSignUpRequested extends AuthEvent {
  final String name;
  final String email;
  final String password;
  final String phone;
  final String role;

  AuthSignUpRequested({
    required this.name,
    required this.email,
    required this.password,
    required this.phone,
    required this.role,
  });
}

final class AuthSignInRequested extends AuthEvent {
  final String email;
  final String password;

  AuthSignInRequested({required this.email, required this.password});
}

final class AuthIsUserLoggedIn extends AuthEvent {}

final class AuthSignOutRequested extends AuthEvent {}
