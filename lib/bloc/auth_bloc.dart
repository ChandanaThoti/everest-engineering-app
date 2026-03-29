import 'package:everest_engineering/bloc/auth_event.dart';
import 'package:everest_engineering/bloc/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthLogin>(loginAuth);
    on<LogOut>(logoutAuth as EventHandler<LogOut, AuthState>);
  }

  Future<void> loginAuth(AuthLogin event, Emitter<AuthState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    await Future.delayed(Duration(seconds: 2));
    await prefs.setString('username', event.username);
    await prefs.setString('email', event.email);
    await prefs.setBool('isLogged', event.isLogged);
    emit(AuthSuccess());
  }

  Future<void> logoutAuth(LogOut event, Emitter<AuthState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    await Future.delayed(Duration(seconds: 2));
    await prefs.setString('username', "");
    await prefs.setString('email', "");
    await prefs.setBool('isLogged', false);
    emit(AuthLogOut());
  }
}
