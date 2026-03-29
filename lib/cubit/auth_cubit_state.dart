import 'dart:io';

class AuthCubitState {
  final String? username;
  final String? email;
  final File? image;

  AuthCubitState({this.username, this.email, this.image});

  AuthCubitState copyWith({String? username, String? email, File? image}) {
    return AuthCubitState(
      username: username ?? this.username,
      email: email ?? this.email,
      image: image ?? this.image,
    );
  }
}
