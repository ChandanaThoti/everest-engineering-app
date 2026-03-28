import 'package:everest_engineering/notifications/notification_service.dart';
import 'package:everest_engineering/services/handle_upload.dart';
import 'package:everest_engineering/services/login_service.dart';
import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  final String username;
  final String email;
  const Profile({super.key, required this.username, required this.email});

  @override
  Widget build(BuildContext context) {
    void handleProfile() async {
      DateTime scheduledTime = DateTime.now().add(const Duration(seconds: 5));
      final isPending = await NotificationService.pendingNotifications();
      if (isPending == false) {
        NotificationService.scheduleNotification(scheduledTime: scheduledTime);
      }
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(SnackBar(content: const Text('Remainder already set!')));
    }

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Hello $username",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 20,
            children: [
              GalleryAccess(),
              Column(
                children: [
                  Card(
                    elevation: 5,
                    margin: EdgeInsets.only(left: 60, right: 60, bottom: 20),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Row(
                        spacing: 15,
                        children: [
                          Icon(Icons.person, size: 20),
                          Text(
                            "UserName:",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(username),
                        ],
                      ),
                    ),
                  ),
                  Card(
                    elevation: 5,
                    margin: EdgeInsets.only(left: 60, right: 60, bottom: 20),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Row(
                        spacing: 15,
                        children: [
                          Icon(Icons.email, size: 20),
                          Text(
                            "Email:",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(email),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              ElevatedButton(
                onPressed: () => LoginService.logOut(context),
                child: Text("LogOut"),
              ),

              ElevatedButton(
                onPressed: () {
                  handleProfile();
                },
                child: Text("Remind me in 5 min"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
