import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/recipe.dart';
import '../repositories/recipes_repository.dart';

class GetRecipes implements UseCase<List<Recipe>, NoParams> {
  final RecipesRepository repository;

  GetRecipes(this.repository);

  @override
  Future<Either<Failure, List<Recipe>>> call(NoParams params) async {
    return await repository.getRecipes();
  }
}
