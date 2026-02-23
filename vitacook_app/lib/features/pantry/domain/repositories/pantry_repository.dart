import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/ingredient.dart';

abstract class PantryRepository {
  Future<Either<Failure, List<Ingredient>>> getPantryIngredients();
}
