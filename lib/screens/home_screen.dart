import 'package:flutter/material.dart';
import 'chat_screen.dart';
import 'status_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("WhatsApp"),
          bottom: const TabBar(tabs: [
            Tab(text:"Chats"),
            Tab(text:"Status"),
          ]),
        ),
        body: const TabBarView(children: [
          ChatScreen(),
          StatusScreen()
        ]),
      ),
    );
  }
}
