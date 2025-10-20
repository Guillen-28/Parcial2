import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/meal.dart';

class MealTile extends StatelessWidget {
  final Meal meal;
  const MealTile({required this.meal, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CachedNetworkImage(
            imageUrl: meal.thumbnail,
            width: 64,
            height: 64,
            fit: BoxFit.cover,
            placeholder: (_, __) =>
                const SizedBox(width: 64, height: 64, child: Center(child: CircularProgressIndicator(strokeWidth: 2))),
            errorWidget: (_, __, ___) => const Icon(Icons.broken_image),
          ),
        ),
        title: Text(meal.name),
        subtitle: Text('${meal.category} • ${meal.area}'),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
