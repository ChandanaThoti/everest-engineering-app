import 'package:flutter/material.dart';
import 'package:everest_engineering/widgets/login_form.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Welcome to Everest Engineering",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              spacing: 20,
              children: [
                Text("SignIn to Continue", style: TextStyle(fontSize: 20)),
                LoginState(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
