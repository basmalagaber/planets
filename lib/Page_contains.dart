import 'package:flutter/material.dart';
import 'app.dart';
import 'page_detailes.dart';

import 'button.dart';

class Information extends StatefulWidget {

  Information({super.key});

  @override
  State<Information> createState() => _InformationState();
}

class _InformationState extends State<Information> {
  int index = 0;
  String tex = "Venus";
  List<String> names = ["Venus", "Uranus", "Sun",
    "Saturn", "Neptune", "Mercury", "Mars", "Jupiter", "Earth"];
  List<List<String>> detail = [
    [
      "Venus is often referred to as Earth's twin due to its similar size and composition. However, its thick atmosphere, composed primarily of carbon dioxide, traps heat, making it the hottest planet in our solar system.",
      "108,209,072",
      "5,832.20",
      "0.62",
      "6,051.80",
      "4.867 × 10²⁴",
      "8.87",
      "4.60 × 10⁸"
    ],
    [
      "Uranus is an ice giant with a unique axial tilt, causing its seasons to be extreme. Its pale blue color is due to the presence of methane in its atmosphere.",
      "2,870,990,000",
      "17.24",
      "84.01",
      "25,362",
      "8.681 × 10²⁵",
      "8.69",
      "8.1 × 10¹⁵"
    ],
    [
      "The Sun is a massive star at the center of our solar system. It provides light, heat, and energy, making life on Earth possible. It is composed primarily of hydrogen and helium.",
      "0",
      "609.12 (rotation)",
      "N/A",
      "696,340",
      "1.989 × 10³⁰",
      "274",
      "6.09 × 10¹²"
    ],
    [
      "Saturn is known for its stunning ring system, composed of ice and rock particles. It is the second-largest planet and has over 80 moons, including Titan, which has its own atmosphere.",
      "1,433,530,000",
      "10.7",
      "29.45",
      "58,232",
      "5.683 × 10²⁶",
      "10.44",
      "4.27 × 10¹⁰"
    ],
    [
      "Neptune, the farthest planet from the Sun, is a deep blue ice giant with strong winds and storms. It has a thin ring system and 14 known moons, including Triton.",
      "4,498,396,441",
      "16.11",
      "164.8",
      "24,622",
      "1.024 × 10²⁶",
      "11.15",
      "7.62 × 10¹⁵"
    ],
    [
      "Mercury is the smallest planet in the solar system and the closest to the Sun. It has a thin atmosphere and extreme temperature fluctuations between day and night.",
      "57,910,000",
      "1,408",
      "0.24",
      "2,439.7",
      "3.301 × 10²³",
      "3.7",
      "7.48 × 10⁷"
    ],
    [
      "Mars, known as the Red Planet, has a thin atmosphere and surface features reminiscent of Earth, including valleys, volcanoes, and polar ice caps. It is a target for exploration.",
      "227,943,824",
      "24.6",
      "1.88",
      "3,390",
      "6.417 × 10²³",
      "3.71",
      "1.44 × 10⁸"
    ],
    [
      "Jupiter is the largest planet in the solar system, known for its Great Red Spot, a giant storm. It has 79 moons, including Europa, which may harbor a subsurface ocean.",
      "778,340,821",
      "9.93",
      "11.86",
      "69,911",
      "1.898 × 10²⁷",
      "24.79",
      "6.14 × 10¹⁰"
    ],
    [
      "Earth, our home planet, is the only known celestial body that supports life. It has vast oceans, a breathable atmosphere, and a moderate climate.",
      "149,598,262",
      "24",
      "1",
      "6,371",
      "5.972 × 10²⁴",
      "9.8",
      "5.1 × 10⁸"
    ],
  ];
  List<String> titles = [
    "Venus: Earth's Toxic Twin",
    "Uranus: The Tilted Planet",
    "The Sun: Our Solar System's Star",
    "Saturn: The Ringed Planet",
    "Neptune: The Distant World",
    "Mercury: The Closest Planet",
    "Mars: The Red Planet",
    "Jupiter: The Gas Giant",
    "Earth: Our Blue Marble"
  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff0E0E0E),
      body: SafeArea(
        child: Column(
          children: [
            App(tex1: "Explore",text2: "Which Planet\nWould you like to explore",),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Image.asset("assets/images/pic$index.png",
                    width: double.infinity,
                    height: 400,),
                ),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 10),
                      child: ElevatedButton(onPressed: () {
                        if (index < 1) {
                          index = 8;
                          FindThePlanet(names);
                        }
                        else {
                          index--;
                          FindThePlanet(names);

                        }
                        setState(() {

                        });
                      },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xffEE403D),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(100))
                        ),
                        child: Icon(Icons.arrow_back,
                          size: 30,
                          color: Colors.white,
                          weight: 40,
                        ),),
                    ),
                    Container(
                      padding:  EdgeInsets.only(left: 90),
                      width: 200,
                      height: 50,
                      child: Text(tex,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,

                        ),),
                    ),

                    Padding(
                      padding: EdgeInsets.only(left: 30),
                      child: ElevatedButton(onPressed: () {
                        if (index > 7) {
                          index = 0;
                          FindThePlanet(names);

                        }
                        else {
                          index++;
                          FindThePlanet(names);

                        }
                        setState(() {

                        });
                      },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xffEE403D),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(100))
                        ),
                        child: Icon(Icons.arrow_forward,
                          size: 30,
                          color: Colors.white,
                          weight: 40,
                        ),),
                    ),
                  ],
                ),

                SizedBox(height: 50,),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  child: Button(text: "Explore $tex",
                    newPage: Details(index: index, detail: detail, names: names, titles: titles,),

                  ),
                  )],
            )
          ],
        ),
      ),
    );
  }

  FindThePlanet(List<String> names) {
    for (int i = 0; i < names.length; i++) {
      if (index == i) {
        tex = names[i];
      }
    }
  }
}