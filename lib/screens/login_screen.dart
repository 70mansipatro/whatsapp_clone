import 'package:flutter/material.dart';
import 'home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          child: const Text("Enter WhatsApp"),
          onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (_)=>const HomeScreen()));
          },
        ),
      ),
    );
  }
}
