import 'dart:io';

import 'package:everest_engineering/cubit/auth_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileCubit extends Cubit<AuthCubitState> {
  ProfileCubit() : super(AuthCubitState(email: null, username: null));
  Future<void> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('username');
    final email = prefs.getString("email");
    emit((state).copyWith(username: username, email: email));
  }

  Future getImage(ImageSource img) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: img);
    emit((state).copyWith(image: File(pickedFile!.path)));
  }
}
