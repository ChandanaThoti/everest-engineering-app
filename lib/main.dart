import 'package:everest_engineering/notifications/notification_service.dart';
import 'package:everest_engineering/widgets/home.dart';
import 'package:everest_engineering/widgets/welcome.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.setup();
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final isLogged = prefs.getBool('isLogged') ?? false;

  runApp(MyApp(isLoggedIn: isLogged));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyApp({super.key, required this.isLoggedIn});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      home: isLoggedIn ? TabState(payload: 'home') : Welcome(),
      debugShowCheckedModeBanner: false,
    );
  }
}
