import '../../../../core/network/dio_client.dart';
import '../../../../config/constants/api_constants.dart';
import '../models/recipe_model.dart';

abstract class RecipesRemoteDataSource {
  Future<List<RecipeModel>> getRecipes();
  Future<RecipeModel> createRecipe({
    required String titulo,
    required String instrucciones,
    required List<int> ingredientIds,
  });
}

class RecipesRemoteDataSourceImpl implements RecipesRemoteDataSource {
  final DioClient dioClient;

  RecipesRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<RecipeModel>> getRecipes() async {
    final response = await dioClient.get(
      '${ApiConstants.apiVersion}/recipes/',
    );

    if (response is List) {
      return response
          .map((json) => RecipeModel.fromJson(json as Map<String, dynamic>))
          .toList();
    }

    throw Exception('Invalid response format');
  }

  @override
  Future<RecipeModel> createRecipe({
    required String titulo,
    required String instrucciones,
    required List<int> ingredientIds,
  }) async {
    final data = {
      'titulo': titulo,
      'instrucciones': instrucciones,
      'ingredient_ids': ingredientIds,
    };

    final response = await dioClient.post(
      '${ApiConstants.apiVersion}/recipes/',
      data: data,
    );

    if (response is Map<String, dynamic>) {
      return RecipeModel.fromJson(response);
    }

    throw Exception('Invalid response format');
  }
}
