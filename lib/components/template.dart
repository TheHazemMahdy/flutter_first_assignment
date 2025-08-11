import 'package:flutter/material.dart';

class MyTemplate extends StatelessWidget {
  final String title;
  final String? description;
  final String imagePath;
  final String shadow;
  final String buttonText;
  final bool showTextField;

  MyTemplate({
    super.key,
    required this.title,
    required this.imagePath,
    this.description,
    required this.buttonText,
    required this.shadow,
    this.showTextField = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          color: Color(0xFFFFA451),
          height: MediaQuery.of(context).size.height * 0.65,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                ),
              ),
              Center(
                child: Image.asset(
                  shadow,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 30),
          child: Text(
            title,
            textAlign: TextAlign.start,
            style: TextStyle(
              color: Color(0xFF27214D),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 8,
        ),
        if(description != null) ...[
          Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 30),
            child: Text(
              description!,
              style: TextStyle(
                color: Color(0xFF5D577E),
                fontSize: 13,
              ),
            ),
          ),
        ],
        SizedBox(
          height: 60,
        ),
        if(showTextField)...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Enter your name",
                filled: true,
                fillColor: Color(0xffF3F1F1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
        Center(
          child: ElevatedButton(
            onPressed: () {
              // Add your button action here
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFFFA451),
              minimumSize: Size(327, 56),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              buttonText,
              style: TextStyle(
                fontSize: 16,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
