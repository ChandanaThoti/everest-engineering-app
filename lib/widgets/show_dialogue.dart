import 'package:everest_engineering/notifications/notification_service.dart';
import 'package:everest_engineering/widgets/home.dart';
import 'package:flutter/material.dart';

class Dialogue {
  static void showDialogue(BuildContext context, String username) {
    showDialog(
      // ignore: use_build_context_synchronously
      context: context,
      builder: (BuildContext dialogueContext) => AlertDialog(
        content: Text("Login Successful"),
        actions: <Widget>[
          ElevatedButton(
            child: const Text("Okay"),
            onPressed: () {
              Navigator.pop(dialogueContext);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TabState(index: 0)),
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
