class PlanetModel {
  final int index; // new field
  final String name;
  final String imagePng;
  final String model3d;
  final String title;
  final String about;
  final double distanceFromSun; // km
  final double lengthOfDay; // hours
  final double orbitalPeriod; // Earth years
  final double radius; // km
  final String mass; // string for scientific notation
  final double gravity; // m/s²
  final String surfaceArea; // string for scientific notation

  PlanetModel({
    required this.index, // required
    required this.name,
    required this.imagePng,
    required this.model3d,
    required this.title,
    required this.about,
    required this.distanceFromSun,
    required this.lengthOfDay,
    required this.orbitalPeriod,
    required this.radius,
    required this.mass,
    required this.gravity,
    required this.surfaceArea,
  });
}

final List<PlanetModel> planets = [
  PlanetModel(
    index: 0,
    name: "Sun",
    imagePng: "sun.png",
    model3d: "sun.glb",
    title: "The Sun: Our Solar System's Star",
    about:
    "The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy...",
    distanceFromSun: 0,
    lengthOfDay: 0,
    orbitalPeriod: 0,
    radius: 695700,
    mass: "1.989 × 10³⁰",
    gravity: 274,
    surfaceArea: "6.09 × 10¹²",
  ),
  PlanetModel(
    index: 1,
    name: "Mercury",
    imagePng: "mercury.png",
    model3d: "mercury.glb",
    title: "Mercury: The Closest Planet",
    about:
    "Mercury is the closest planet to the Sun. It has a rocky surface full of craters...",
    distanceFromSun: 57909227,
    lengthOfDay: 1407.60,
    orbitalPeriod: 0.24,
    radius: 2439.70,
    mass: "3.301 × 10²³",
    gravity: 3.7,
    surfaceArea: "7.48 × 10⁷",
  ),
  PlanetModel(
    index: 2,
    name: "Venus",
    imagePng: "venus.png",
    model3d: "venus.glb",
    title: "Venus: Earth's Toxic Twin",
    about:
    "Venus is often referred to as Earth's twin due to its similar size and composition...",
    distanceFromSun: 108209072,
    lengthOfDay: 5832.20,
    orbitalPeriod: 0.62,
    radius: 6051.80,
    mass: "4.867 × 10²⁴",
    gravity: 8.87,
    surfaceArea: "4.60 × 10⁸",
  ),
  PlanetModel(
    index: 3,
    name: "Earth",
    imagePng: "earth.png",
    model3d: "earth.glb",
    title: "Earth: Our Blue Marble",
    about:
    "Earth is the only known planet in the universe that supports life...",
    distanceFromSun: 149598026,
    lengthOfDay: 23.93,
    orbitalPeriod: 1,
    radius: 6371,
    mass: "5.972 × 10²⁴",
    gravity: 9.81,
    surfaceArea: "5.10 × 10⁸",
  ),
  PlanetModel(
    index: 4,
    name: "Mars",
    imagePng: "mars.png",
    model3d: "mars.glb",
    title: "Mars: The Red Planet",
    about:
    "Mars, often called the Red Planet due to its iron oxide dust...",
    distanceFromSun: 227943824,
    lengthOfDay: 24.62,
    orbitalPeriod: 1.88,
    radius: 3389.50,
    mass: "6.39 × 10²³",
    gravity: 3.71,
    surfaceArea: "1.45 × 10⁸",
  ),
  PlanetModel(
    index: 5,
    name: "Jupiter",
    imagePng: "jupiter.png",
    model3d: "jupiter.glb",
    title: "Jupiter: The Gas Giant",
    about:
    "Jupiter is the largest planet in our solar system, with a turbulent atmosphere...",
    distanceFromSun: 778547669,
    lengthOfDay: 9.92,
    orbitalPeriod: 11.86,
    radius: 69911,
    mass: "1.898 × 10²⁷",
    gravity: 24.79,
    surfaceArea: "6.21 × 10¹⁵",
  ),
  PlanetModel(
    index: 6,
    name: "Saturn",
    imagePng: "saturn.png",
    model3d: "saturn.glb",
    title: "Saturn: The Ringed Planet",
    about:
    "Saturn is a gas giant best known for its magnificent ring system...",
    distanceFromSun: 1426666422,
    lengthOfDay: 10.66,
    orbitalPeriod: 29.46,
    radius: 58232,
    mass: "5.683 × 10²⁶",
    gravity: 10.44,
    surfaceArea: "4.27 × 10¹⁵",
  ),
  PlanetModel(
    index: 7,
    name: "Uranus",
    imagePng: "uranus.png",
    model3d: "uranus.glb",
    title: "Uranus: The Tilted Planet",
    about:
    "Uranus is an ice giant with a unique axial tilt that causes extreme seasons...",
    distanceFromSun: 2870990000,
    lengthOfDay: 17.24,
    orbitalPeriod: 84.01,
    radius: 25362,
    mass: "8.681 × 10²⁵",
    gravity: 8.69,
    surfaceArea: "8.1 × 10¹⁵",
  ),
  PlanetModel(
    index: 8,
    name: "Neptune",
    imagePng: "neptune.png",
    model3d: "neptune.glb",
    title: "Neptune: The Distant World",
    about:
    "Neptune is the farthest known planet in the solar system...",
    distanceFromSun: 4498252900,
    lengthOfDay: 16.11,
    orbitalPeriod: 164.8,
    radius: 24622,
    mass: "1.024 × 10²⁶",
    gravity: 11.15,
    surfaceArea: "7.65 × 10¹⁵",
  ),
];
