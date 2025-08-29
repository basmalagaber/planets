import 'package:flutter/material.dart';
import 'app.dart';
import 'models/planet.dart';
import 'page_detailes.dart';
import 'button.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: index);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0E0E0E),
      body: SafeArea(
        child: Column(
          children: [
            App(
              tex1: "Explore",
              text2: "Which Planet\nWould you like to explore",
            ),

            // PageView
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: planets.length,
                onPageChanged: (newIndex) {
                  setState(() {
                    index = newIndex;
                  });
                },
                itemBuilder: (context, indexx) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Image.asset(
                          "assets/images/${planets[indexx].imagePng}",
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            // Row with arrows + name
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: ElevatedButton(
                    onPressed: () {
                      if (index > 0) {
                        _pageController.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        _pageController.jumpToPage(planets.length - 1);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffEE403D),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                    child: const Icon(Icons.arrow_back,
                        size: 30, color: Colors.white),
                  ),
                ),

                Text(
                  planets[index].name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: ElevatedButton(
                    onPressed: () {
                      if (index < planets.length - 1) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        _pageController.jumpToPage(0);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffEE403D),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                    child: const Icon(Icons.arrow_forward,
                        size: 30, color: Colors.white),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Button to explore
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              child: Button(
                text: "Explore ${planets[index].name}",
                newPage: Details(
                  planet: planets[index],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
