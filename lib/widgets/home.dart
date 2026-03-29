import 'package:everest_engineering/screens/home_screen.dart';
import 'package:everest_engineering/screens/profile.dart';
import 'package:flutter/material.dart';

class TabState extends StatefulWidget {
  final int? index;
  final String? payload;

  const TabState({super.key, this.index, this.payload});
  @override
  State<TabState> createState() => Tabs();
}

class Tabs extends State<TabState> {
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
            Center(child: ProfileState()),
          ],
        ),
        bottomNavigationBar: BottomAppBar(
          child: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: "Home"),
              Tab(icon: Icon(Icons.person), text: "Profile"),
            ],
          ),
        ),
      ),
    );
  }
}
