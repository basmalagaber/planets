import 'package:flutter/material.dart';

class App extends StatelessWidget {
  String tex1="";
  String text2="";
   App({required this.tex1,required this.text2,super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Transform.rotate(
          angle: 3.14,
          child: Image.asset("assets/images/shape2.png",
            width: 400,
            height: 250,
            fit: BoxFit.cover,),),
        Padding(
          padding: const EdgeInsets.only(left: 150, top: 10),
          child: Text(tex1,
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
            ),),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20, top: 80),
          child: Text(text2,
            style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.bold
            ),),
        ),
      ],
    );
  }
}
