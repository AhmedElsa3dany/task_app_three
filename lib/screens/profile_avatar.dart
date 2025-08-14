import 'dart:io';
import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  final File? image;
  final double radius;

  const ProfileAvatar({
    Key? key,
    required this.image,
    this.radius = 60,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundImage: image != null ? FileImage(image!) : null,
      child: image == null
          ? const Icon(Icons.person, size: 50, color: Colors.white)
          : null,
      backgroundColor: Colors.grey.shade400,
    );
  }
}
