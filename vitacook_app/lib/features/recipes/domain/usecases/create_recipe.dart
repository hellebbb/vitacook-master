import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/recipe.dart';
import '../repositories/recipes_repository.dart';

class CreateRecipe implements UseCase<Recipe, CreateRecipeParams> {
  final RecipesRepository repository;

  CreateRecipe(this.repository);

  @override
  Future<Either<Failure, Recipe>> call(CreateRecipeParams params) async {
    return await repository.createRecipe(
      titulo: params.titulo,
      instrucciones: params.instrucciones,
      ingredientIds: params.ingredientIds,
    );
  }
}

class CreateRecipeParams extends Equatable {
  final String titulo;
  final String instrucciones;
  final List<int> ingredientIds;

  const CreateRecipeParams({
    required this.titulo,
    required this.instrucciones,
    required this.ingredientIds,
  });

  @override
  List<Object?> get props => [titulo, instrucciones, ingredientIds];
}
