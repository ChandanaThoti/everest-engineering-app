import 'package:everest_engineering/services/handle_upload.dart';
import 'package:everest_engineering/services/login_service.dart';
import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  final String username;
  final String email;
  const Profile({super.key, required this.username, required this.email});
  @override
  Widget build(BuildContext context) {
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
                        children: [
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
                        children: [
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

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => GalleryAccess(),
                    child: Text("Edit"),
                  ),
                ],
              ),

              ElevatedButton(
                onPressed: () => LoginService.logOut(context),
                child: Text("LogOut"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
