import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../config/constants/api_constants.dart';
import '../network/dio_client.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  
  // Core
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => DioClient(sl()));
  
  // Features will be registered here
  // Example:
  // _initRecipesFeature();
  // _initPantryFeature();
}

// void _initRecipesFeature() {
//   // Data sources
//   sl.registerLazySingleton<RecipeRemoteDataSource>(
//     () => RecipeRemoteDataSourceImpl(dioClient: sl()),
//   );
//   
//   // Repositories
//   sl.registerLazySingleton<RecipeRepository>(
//     () => RecipeRepositoryImpl(remoteDataSource: sl()),
//   );
//   
//   // Use cases
//   sl.registerLazySingleton(() => GetRecipes(sl()));
//   
//   // Bloc
//   sl.registerFactory(
//     () => RecipeBloc(getRecipes: sl()),
//   );
// }
