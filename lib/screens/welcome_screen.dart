import 'package:flutter/material.dart';
import 'package:f1_assignment/components/template.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MyTemplate(title: "Get The Freshest Fruit Salad Combo", imagePath: 'assets/images/welcome_image.png', description: "We deliver the best and freshest fruit salad in town. Order for a combo today!!!", buttonText: "Let’s Continue", shadow: 'assets/images/shadow1.png')
      ],
    );
  }
}
