import 'package:everest_engineering/widgets/home.dart';
import 'package:everest_engineering/widgets/welcome.dart';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final username = prefs.getString('username') ?? "";
  final email = prefs.getString('email') ?? "";
  final isLogged = prefs.getBool('isLogged') ?? false;

  runApp(MyApp(username: username, email: email, isLoggedIn: isLogged));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  final String username;
  final String email;
  const MyApp({
    super.key,
    required this.username,
    required this.email,
    required this.isLoggedIn,
  });
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: isLoggedIn ? Home(username: username, email: email) : Welcome(),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
