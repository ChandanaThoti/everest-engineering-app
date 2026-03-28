import 'package:everest_engineering/config/shared_pref.dart';
import 'package:everest_engineering/notifications/notification_service.dart';
import 'package:everest_engineering/widgets/home.dart';
import 'package:everest_engineering/widgets/welcome.dart';
import 'package:flutter/material.dart';

class LoginService {
  static Future<Null> login(
    String username,
    String email,
    bool isLogged,
    BuildContext context,
  ) async {
    final prefs = await SharedPref.pref;
    prefs.setString('username', username);
    prefs.setString('email', email);
    prefs.setBool('isLogged', isLogged);

    if (username != '' && email != '') {
      showDialog(
        // ignore: use_build_context_synchronously
        context: context,
        builder: (BuildContext dialogueContext) => AlertDialog(
          content: Text("Login Successful $username"),
          actions: <Widget>[
            ElevatedButton(
              child: const Text("Okay"),
              onPressed: () {
                Navigator.pop(dialogueContext);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TabState(payload: "home"),
                  ),
                );
                NotificationService.showLocalNotification(username);
              },
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
          ],
        ),
      );
    }
  }

  static Future<Null> logOut(BuildContext context) async {
    final prefs = await SharedPref.pref;
    prefs.setString('username', "");
    prefs.setString('email', "");
    prefs.setBool('isLogged', false);

    // ignore: use_build_context_synchronously
    Navigator.push(context, MaterialPageRoute(builder: (context) => Welcome()));
  }
}
