import 'dart:io';
import 'package:appthree/screens/custom_bottom_nav_bar.dart';
import 'package:appthree/screens/custom_button.dart';
import 'package:appthree/screens/custom_text_field.dart';
import 'package:appthree/screens/profile_avatar.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ContactForm extends StatefulWidget {
  @override
  _ContactFormState createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  File? _image;
  final picker = ImagePicker();

  Future<void> _pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {},
        ),
        title: const Text(
          'Contact Form',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ProfileAvatar(image: _image),
            const SizedBox(height: 20),
            CustomButton(text: 'Upload Image', onPressed: _pickImage),
            const SizedBox(height: 40),
            const CustomTextField(label: 'Full Name'),
            const SizedBox(height: 10),
            const CustomTextField(label: 'Email'),
            const SizedBox(height: 10),
            const CustomTextField(label: 'Message', maxLines: 3),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: CustomButton(
                text: 'Submit',
                onPressed: () {
                  // handle submit
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 1),
    );
  }
}
