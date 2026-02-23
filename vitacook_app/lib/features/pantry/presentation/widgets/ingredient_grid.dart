import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../domain/entities/ingredient.dart';
import 'ingredient_grid_item.dart';

class IngredientGrid extends StatelessWidget {
  final List<Ingredient> ingredients;

  const IngredientGrid({
    super.key,
    required this.ingredients,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(16.w),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 1.1,
      ),
      itemCount: ingredients.length,
      itemBuilder: (context, index) {
        return IngredientGridItem(ingredient: ingredients[index]);
      },
    );
  }
}
