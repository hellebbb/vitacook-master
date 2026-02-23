import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/recipe.dart';

abstract class RecipesRepository {
  Future<Either<Failure, List<Recipe>>> getRecipes();
  Future<Either<Failure, Recipe>> createRecipe({
    required String titulo,
    required String instrucciones,
    required List<int> ingredientIds,
  });
}
