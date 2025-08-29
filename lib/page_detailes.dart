import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'home_screen.dart';
import 'app.dart';
import 'models/planet.dart';

class Details extends StatelessWidget {
  final PlanetModel planet;
  Flutter3DController controller = Flutter3DController();
   Details({Key? key, required this.planet}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0E0E0E),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  App(tex1: planet.name, text2: planet.title),
                  Positioned(
                    left: 16,
                    top: 16,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HomeScreen(),
                          ),
                        );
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
              AspectRatio(
                aspectRatio: 1,
                child: Flutter3DViewer(
                  src: "assets/models/${planet.model3d}",
                  controller: controller,
                ),
              ),

              buildInfoRow("About", "\n${planet.about}"),
              buildInfoRow("Distance from Sun (km)", "${planet.distanceFromSun}"),
              buildInfoRow("Length of Day (hours)", "${planet.lengthOfDay}"),
              buildInfoRow("Orbital Period (Earth years)", "${planet.orbitalPeriod}"),
              buildInfoRow("Radius (km)", "${planet.radius}"),
              buildInfoRow("Mass (kg)", planet.mass),
              buildInfoRow("Gravity (m/s²)", "${planet.gravity}"),
              buildInfoRow("Surface Area (km²)", planet.surfaceArea),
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
