import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'config/routes/app_router.dart';
import 'config/theme/app_theme.dart';
import 'core/di/injection_container.dart' as di;
import 'core/network/dio_client.dart';
import 'features/pantry/data/datasources/pantry_remote_datasource.dart';
import 'features/pantry/data/repositories/pantry_repository_impl.dart';
import 'features/pantry/domain/repositories/pantry_repository.dart';
import 'features/pantry/domain/usecases/get_pantry_ingredients.dart';
import 'features/pantry/presentation/controllers/pantry_controller.dart';
import 'features/recipes/data/datasources/recipes_remote_datasource.dart';
import 'features/recipes/data/repositories/recipes_repository_impl.dart';
import 'features/recipes/domain/repositories/recipes_repository.dart';
import 'features/recipes/domain/usecases/create_recipe.dart';
import 'features/recipes/domain/usecases/get_recipes.dart';
import 'features/recipes/presentation/controllers/recipes_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(
    MultiProvider(
      providers: [
        Provider<Dio>(create: (_) => Dio()),
        ProxyProvider<Dio, DioClient>(
          update: (_, dio, __) => DioClient(dio),
        ),

        // Pantry providers
        ProxyProvider<DioClient, PantryRemoteDataSource>(
          update: (_, dioClient, __) =>
              PantryRemoteDataSourceImpl(dioClient: dioClient),
        ),
        ProxyProvider<PantryRemoteDataSource, PantryRepository>(
          update: (_, ds, __) => PantryRepositoryImpl(remoteDataSource: ds),
        ),
        ProxyProvider<PantryRepository, GetPantryIngredients>(
          update: (_, repo, __) => GetPantryIngredients(repo),
        ),
        ChangeNotifierProvider<PantryController>(
          create: (context) => PantryController(
            getPantryIngredients: context.read<GetPantryIngredients>(),
          ),
        ),

        // Recipes providers
        ProxyProvider<DioClient, RecipesRemoteDataSource>(
          update: (_, dioClient, __) =>
              RecipesRemoteDataSourceImpl(dioClient: dioClient),
        ),
        ProxyProvider<RecipesRemoteDataSource, RecipesRepository>(
          update: (_, ds, __) => RecipesRepositoryImpl(remoteDataSource: ds),
        ),
        ProxyProvider<RecipesRepository, GetRecipes>(
          update: (_, repo, __) => GetRecipes(repo),
        ),
        ProxyProvider<RecipesRepository, CreateRecipe>(
          update: (_, repo, __) => CreateRecipe(repo),
        ),
        ChangeNotifierProvider<RecipesController>(
          create: (context) => RecipesController(
            getRecipes: context.read<GetRecipes>(),
            createRecipe: context.read<CreateRecipe>(),
          ),
        ),
      ],
      child: const VitaCookApp(),
    ),
  );
}

class VitaCookApp extends StatelessWidget {
  const VitaCookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiProvider(
          providers: [
            Provider<Dio>(create: (_) => Dio()),
            ProxyProvider<Dio, DioClient>(
              update: (_, dio, __) => DioClient(dio),
            ),

            // Pantry providers
            ProxyProvider<DioClient, PantryRemoteDataSource>(
              update: (_, dioClient, __) =>
                  PantryRemoteDataSourceImpl(dioClient: dioClient),
            ),
            ProxyProvider<PantryRemoteDataSource, PantryRepository>(
              update: (_, ds, __) => PantryRepositoryImpl(remoteDataSource: ds),
            ),
            ProxyProvider<PantryRepository, GetPantryIngredients>(
              update: (_, repo, __) => GetPantryIngredients(repo),
            ),
            ChangeNotifierProvider<PantryController>(
              create: (context) => PantryController(
                getPantryIngredients: context.read<GetPantryIngredients>(),
              ),
            ),

            // Recipes providers
            ProxyProvider<DioClient, RecipesRemoteDataSource>(
              update: (_, dioClient, __) =>
                  RecipesRemoteDataSourceImpl(dioClient: dioClient),
            ),
            ProxyProvider<RecipesRemoteDataSource, RecipesRepository>(
              update: (_, ds, __) =>
                  RecipesRepositoryImpl(remoteDataSource: ds),
            ),
            ProxyProvider<RecipesRepository, GetRecipes>(
              update: (_, repo, __) => GetRecipes(repo),
            ),
            ProxyProvider<RecipesRepository, CreateRecipe>(
              update: (_, repo, __) => CreateRecipe(repo),
            ),
            ChangeNotifierProvider<RecipesController>(
              create: (context) => RecipesController(
                getRecipes: context.read<GetRecipes>(),
                createRecipe: context.read<CreateRecipe>(),
              ),
            ),
          ],
          child: MaterialApp.router(
            title: 'VitaCook',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.system,
            routerConfig: AppRouter.router,
          ),
        );
      },
    );
  }
}
