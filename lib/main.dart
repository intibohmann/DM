import 'package:flutter/material.dart';

// Import das telas
import 'screens/home_screen.dart';
import 'screens/form_screen.dart';
import 'screens/pets_list_screen.dart';
import 'screens/animal_age_screen.dart';
import 'screens/statistics_screen.dart';
import 'screens/rescue_animals_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pet Rescue App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/form': (context) => const FormScreen(),
        '/pets_list': (context) => const PetsListScreen(),
        '/animal_age': (context) => const AnimalAgeScreen(),
        '/statistics': (context) => const StatisticsScreen(),
        '/rescue_animals': (context) => const RescueAnimalsScreen(),
      },
    );
  }
}
