import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'services/api_service.dart';
import 'repositories/meal_repository.dart';

void main() {
  final apiService = ApiService();
  final mealRepo = MealRepository(apiService);
  runApp(MyApp(mealRepo: mealRepo));
}

class MyApp extends StatelessWidget {
  final MealRepository mealRepo;
  const MyApp({required this.mealRepo, super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Parcial2 - Recetas',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
        useMaterial3: true,
      ),
      home: HomeScreen(mealRepository: mealRepo),
      debugShowCheckedModeBanner: false,
    );
  }
}
