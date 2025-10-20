import 'package:flutter/material.dart';
import '../repositories/meal_repository.dart';
import '../models/meal.dart';
import 'package:cached_network_image/cached_network_image.dart';

class DetailScreen extends StatefulWidget {
  final String mealId;
  final MealRepository mealRepository;
  const DetailScreen({required this.mealId, required this.mealRepository, super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  Meal? meal;
  bool loading = true;
  String error = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      loading = true;
      error = '';
    });
    try {
      final m = await widget.mealRepository.getMealById(widget.mealId);
      if (m == null) {
        setState(() => error = 'No se encontró la receta');
      } else {
        setState(() => meal = m);
      }
    } catch (e) {
      setState(() => error = e.toString());
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(meal?.name ?? 'Detalle')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error.isNotEmpty
              ? Center(child: Text(error))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CachedNetworkImage(
                        imageUrl: meal!.thumbnail,
                        width: double.infinity,
                        height: 200,
                        fit: BoxFit.cover,
                        placeholder: (_, __) =>
                            const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
                      ),
                      const SizedBox(height: 12),
                      Text(meal!.name, style: Theme.of(context).textTheme.headlineSmall),
                      const SizedBox(height: 6),
                      Text('${meal!.category} • ${meal!.area}', style: Theme.of(context).textTheme.bodyMedium),
                      const Divider(height: 20),
                      const Text('Ingredientes', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 8),
                      ...meal!.ingredients.map((i) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 3),
                            child: Row(
                              children: [
                                const Icon(Icons.check_circle_outline, size: 18),
                                const SizedBox(width: 8),
                                Expanded(child: Text(i)),
                              ],
                            ),
                          )),
                      const Divider(height: 20),
                      const Text('Instrucciones', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 8),
                      Text(meal!.instructions),
                    ],
                  ),
                ),
    );
  }
}
