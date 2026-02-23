import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/ingredient.dart';
import '../repositories/pantry_repository.dart';

class GetPantryIngredients implements UseCase<List<Ingredient>, NoParams> {
  final PantryRepository repository;

  GetPantryIngredients(this.repository);

  @override
  Future<Either<Failure, List<Ingredient>>> call(NoParams params) async {
    return await repository.getPantryIngredients();
  }
}
