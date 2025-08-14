import 'package:appthree/screens/content_from.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const ContactFormApp());
}

class ContactFormApp extends StatelessWidget {
  const ContactFormApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ContactForm(),
    );
  }
}
