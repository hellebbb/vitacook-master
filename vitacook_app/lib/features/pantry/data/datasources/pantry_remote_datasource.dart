import '../../../../core/network/dio_client.dart';
import '../../../../config/constants/api_constants.dart';
import '../models/ingredient_model.dart';

abstract class PantryRemoteDataSource {
  Future<List<IngredientModel>> getPantryIngredients();
}

class PantryRemoteDataSourceImpl implements PantryRemoteDataSource {
  final DioClient dioClient;

  PantryRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<IngredientModel>> getPantryIngredients() async {
    final response = await dioClient.get(
      '${ApiConstants.apiVersion}/pantry/',
    );

    if (response is List) {
      return response
          .map((json) => IngredientModel.fromJson(json as Map<String, dynamic>))
          .toList();
    }

    throw Exception('Invalid response format');
  }
}
