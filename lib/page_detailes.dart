import 'package:flutter/material.dart';

import 'Page_contains.dart';
import 'app.dart';

class Details extends StatelessWidget {
  final int index;
  final List<List<String>> detail;
  final List<String> names;
  
  final List<String> titles;
  const Details({Key? key, required this.index, required this.detail, required this.names, required this.titles})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final planetData = detail[index];
    final planName = names[index];
    final planTitle = titles[index];
    return Scaffold(
      backgroundColor: const Color(0xff0E0E0E),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  App(tex1: planName,text2: planTitle,),
                  Positioned(
                    left: 16,
                    top: 16,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => Information()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xffEE403D),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                      child: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Image.asset(
                  "assets/images/pic$index.png",
                  width: double.infinity,
                  height: 300,
                ),
              ),
              buildInfoRow("About", "\n${planetData[0]}"),
              buildInfoRow("Distance from Sun (km)", planetData[1]),
              buildInfoRow("Length of Day (hours)", planetData[2]),
              buildInfoRow("Orbital Period (Earth years)", planetData[3]),
              buildInfoRow("Radius (km)", planetData[4]),
              buildInfoRow("Mass (kg)", planetData[5]),
              buildInfoRow("Gravity (m/s²)", planetData[6]),
              buildInfoRow("Surface Area (km²)", planetData[7]),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$label: ",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
