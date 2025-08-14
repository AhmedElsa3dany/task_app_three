import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            'Home Screen',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.blueAccent,
          iconTheme: IconThemeData(color: Colors.white),
        ),
        body: Center(
          child: Text(
            "Always Smile",
            style: TextStyle(fontSize: 50),
          ),
        ));
  }
}
