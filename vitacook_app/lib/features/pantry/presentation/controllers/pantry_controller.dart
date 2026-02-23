import 'package:flutter/foundation.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/ingredient.dart';
import '../../domain/usecases/get_pantry_ingredients.dart';

enum PantryStatus { initial, loading, success, error }

class PantryController extends ChangeNotifier {
  final GetPantryIngredients getPantryIngredients;

  PantryController({required this.getPantryIngredients});

  PantryStatus _status = PantryStatus.initial;
  List<Ingredient> _ingredients = [];
  String _errorMessage = '';

  PantryStatus get status => _status;
  List<Ingredient> get ingredients => _ingredients;
  String get errorMessage => _errorMessage;

  Future<void> loadPantryIngredients() async {
    _status = PantryStatus.loading;
    notifyListeners();

    final result = await getPantryIngredients(NoParams());

    result.fold(
      (failure) {
        _status = PantryStatus.error;
        _errorMessage = failure.message;
        notifyListeners();
      },
      (ingredients) {
        _status = PantryStatus.success;
        _ingredients = ingredients;
        notifyListeners();
      },
    );
  }

  void retry() {
    loadPantryIngredients();
  }
}
