import '../../domain/entities/recipe.dart';

class RecipeModel extends Recipe {
  const RecipeModel({
    required super.id,
    required super.titulo,
    required super.instrucciones,
    required super.ingredientIds,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    return RecipeModel(
      id: json['id'] as int,
      titulo: json['titulo'] as String,
      instrucciones: json['instrucciones'] as String,
      ingredientIds: (json['ingredient_ids'] as List<dynamic>?)
              ?.map((e) => e as int)
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'titulo': titulo,
      'instrucciones': instrucciones,
      'ingredient_ids': ingredientIds,
    };
  }

  factory RecipeModel.fromEntity(Recipe recipe) {
    return RecipeModel(
      id: recipe.id,
      titulo: recipe.titulo,
      instrucciones: recipe.instrucciones,
      ingredientIds: recipe.ingredientIds,
    );
  }
}
