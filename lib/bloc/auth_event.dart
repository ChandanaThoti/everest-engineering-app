abstract class AuthEvent {}

class AuthLogin extends AuthEvent {
  final String username;
  final String email;
  final bool isLogged;
  AuthLogin({
    required this.username,
    required this.email,
    required this.isLogged,
  });
}

class LogOut extends AuthEvent {}
