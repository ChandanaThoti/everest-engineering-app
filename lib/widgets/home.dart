import 'package:everest_engineering/screens/home_screen.dart';
import 'package:everest_engineering/screens/profile.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TabState extends StatefulWidget {
  final int? index;
  final String payload;
  const TabState({super.key, this.index, required this.payload});
  @override
  State<TabState> createState() => Tabs();
}

class Tabs extends State<TabState> {
  String username = '';
  String email = '';
  Future<void> loadUserData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? loadedUsername = prefs.getString('username');
    final String? loadedEmail = prefs.getString('email');
    setState(() {
      username = loadedUsername ?? '';
      email = loadedEmail ?? '';
    });
  }

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      key: ValueKey(widget.index),
      initialIndex: widget.index ?? 0,
      length: 2,
      child: Scaffold(
        body: TabBarView(
          children: <Widget>[
            Center(child: HomeScreen()),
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
