import 'package:flutter/material.dart';
import '../repositories/meal_repository.dart';
import '../models/meal.dart';
import '../widgets/meal_tile.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final MealRepository mealRepository;
  const HomeScreen({required this.mealRepository, super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Meal> meals = [];
  bool loading = false;
  String error = '';
  final TextEditingController controller = TextEditingController(text: 'chicken');

  @override
  void initState() {
    super.initState();
    _search(controller.text);
  }

  Future<void> _search(String query) async {
    setState(() {
      loading = true;
      error = '';
      meals = [];
    });
    try {
      final results = await widget.mealRepository.searchMeals(query.trim());
      setState(() {
        meals = results;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
      });
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recetas - Parcial2')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: 'Buscar por nombre (ej. chicken, beef)',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (v) => _search(v),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () => _search(controller.text),
                child: const Text('Buscar'),
              )
            ]),
            const SizedBox(height: 12),
            if (loading) const Center(child: CircularProgressIndicator()),
            if (error.isNotEmpty)
              Expanded(child: Center(child: Text(error))),
            if (!loading && error.isEmpty)
              Expanded(
                child: meals.isEmpty
                    ? const Center(child: Text('No hay resultados. Intenta otra búsqueda.'))
                    : ListView.builder(
                        itemCount: meals.length,
                        itemBuilder: (context, index) {
                          final meal = meals[index];
                          return GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailScreen(
                                  mealId: meal.id,
                                  mealRepository: widget.mealRepository,
                                ),
                              ),
                            ),
                            child: MealTile(meal: meal),
                          );
                        },
                      ),
              ),
          ],
        ),
      ),
    );
  }
}
