import 'package:flutter/material.dart';
import 'package:f1_assignment/components/template.dart';

class AuthenticationScreen extends StatelessWidget {
  const AuthenticationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MyTemplate(title: "What is your firstname?", imagePath: 'assets/images/authentication_image.png', buttonText: 'Start Ordering', shadow: 'assets/images/shadow1.png', showTextField: true,)
      ],
    );
  }
}
