import 'package:everest_engineering/screens/home_screen.dart';
import 'package:everest_engineering/screens/profile.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  final String username;
  final String email;
  const Home({super.key, required this.username, required this.email});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: TabBarView(
          children: <Widget>[
            Center(child: const HomeScreen()),
            Center(
              child: Profile(username: username, email: email),
            ),
          ],
        ),
        bottomNavigationBar: BottomAppBar(
          child: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home)),
              Tab(icon: Icon(Icons.person)),
            ],
          ),
        ),
      ),
    );
  }
}
