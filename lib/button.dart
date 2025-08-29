import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  final String text;
  final Widget newPage;

  Button({required this.text, required this.newPage, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ElevatedButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => newPage),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xffEE403D),
            padding: const EdgeInsets.only(left: 20, top: 10, bottom: 10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                ),
              ),
              Icon(Icons.arrow_forward,
              color: Colors.white,
              size: 33,)
            ],
          ),
        ),
      ],
    );
  }
}
