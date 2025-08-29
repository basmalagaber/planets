import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'button.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff0E0E0E),
      body: SafeArea(
          child: Stack(
            children: [
              Image.asset("assets/images/shape1.png"),
              Container(
                margin: EdgeInsets.only(top:300,left: 30),
                child: Text("Explore\nThe\nUniverse",
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),),
              ),
              Container(
                margin: EdgeInsets.all(20),
                child: Button( text: "Explore",
                  newPage: HomeScreen()),
              ),
            ],
          )),
    );
  }
}
