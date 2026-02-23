import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../../core/network/dio_client.dart';
import 'data/datasources/recipes_remote_datasource.dart';
import 'data/repositories/recipes_repository_impl.dart';
import 'domain/repositories/recipes_repository.dart';
import 'domain/usecases/create_recipe.dart';
import 'domain/usecases/get_recipes.dart';
import 'presentation/controllers/recipes_controller.dart';

class RecipesInjection {
  static List<SingleChildWidget> providers = [
    Provider<RecipesRemoteDataSource>(
      create: (context) => RecipesRemoteDataSourceImpl(
        dioClient: context.read<DioClient>(),
      ),
    ),
    Provider<RecipesRepository>(
      create: (context) => RecipesRepositoryImpl(
        remoteDataSource: context.read<RecipesRemoteDataSource>(),
      ),
    ),
    Provider<GetRecipes>(
      create: (context) => GetRecipes(
        context.read<RecipesRepository>(),
      ),
    ),
    Provider<CreateRecipe>(
      create: (context) => CreateRecipe(
        context.read<RecipesRepository>(),
      ),
    ),
    ChangeNotifierProvider<RecipesController>(
      create: (context) => RecipesController(
        getRecipes: context.read<GetRecipes>(),
        createRecipe: context.read<CreateRecipe>(),
      ),
    ),
  ];
}
