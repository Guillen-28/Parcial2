import '../services/api_service.dart';
import '../models/meal.dart';

class MealRepository {
  final ApiService api;
  MealRepository(this.api);

  Future<List<Meal>> searchMeals(String name) async {
    final raw = await api.searchMealsByName(name);
    return raw.map((m) => Meal.fromJson(m as Map<String, dynamic>)).toList();
  }

  Future<Meal?> getMealById(String id) async {
    final raw = await api.lookupById(id);
    if (raw == null) return null;
    return Meal.fromJson(raw);
  }
}
