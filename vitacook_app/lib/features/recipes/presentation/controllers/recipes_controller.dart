import 'package:flutter/foundation.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/recipe.dart';
import '../../domain/usecases/create_recipe.dart';
import '../../domain/usecases/get_recipes.dart';

enum RecipesStatus { initial, loading, success, error }

class RecipesController extends ChangeNotifier {
  final GetRecipes getRecipes;
  final CreateRecipe createRecipe;

  RecipesController({
    required this.getRecipes,
    required this.createRecipe,
  });

  RecipesStatus _status = RecipesStatus.initial;
  List<Recipe> _recipes = [];
  String _errorMessage = '';
  bool _isCreating = false;

  RecipesStatus get status => _status;
  List<Recipe> get recipes => _recipes;
  String get errorMessage => _errorMessage;
  bool get isCreating => _isCreating;

  Future<void> loadRecipes() async {
    _status = RecipesStatus.loading;
    notifyListeners();

    final result = await getRecipes(NoParams());

    result.fold(
      (failure) {
        _status = RecipesStatus.error;
        _errorMessage = failure.message;
        notifyListeners();
      },
      (recipes) {
        _status = RecipesStatus.success;
        _recipes = recipes;
        notifyListeners();
      },
    );
  }

  Future<bool> addRecipe({
    required String titulo,
    required String instrucciones,
    required List<int> ingredientIds,
  }) async {
    _isCreating = true;
    notifyListeners();

    final params = CreateRecipeParams(
      titulo: titulo,
      instrucciones: instrucciones,
      ingredientIds: ingredientIds,
    );

    final result = await createRecipe(params);

    _isCreating = false;

    return result.fold(
      (failure) {
        _errorMessage = failure.message;
        notifyListeners();
        return false;
      },
      (recipe) {
        _recipes.add(recipe);
        notifyListeners();
        return true;
      },
    );
  }

  void retry() {
    loadRecipes();
  }
}
