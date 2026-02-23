import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';
import 'data/datasources/pantry_remote_datasource.dart';
import 'data/repositories/pantry_repository_impl.dart';
import 'domain/repositories/pantry_repository.dart';
import 'domain/usecases/get_pantry_ingredients.dart';
import 'presentation/controllers/pantry_controller.dart';

class PantryInjection {
  static DioClient? _dioClient;
  static PantryRemoteDataSource? _remoteDataSource;
  static PantryRepository? _repository;
  static GetPantryIngredients? _getPantryIngredients;
  static PantryController? _controller;

  static DioClient get dioClient {
    _dioClient ??= DioClient(Dio());
    return _dioClient!;
  }

  static PantryRemoteDataSource get remoteDataSource {
    _remoteDataSource ??= PantryRemoteDataSourceImpl(dioClient: dioClient);
    return _remoteDataSource!;
  }

  static PantryRepository get repository {
    _repository ??= PantryRepositoryImpl(remoteDataSource: remoteDataSource);
    return _repository!;
  }

  static GetPantryIngredients get getPantryIngredients {
    _getPantryIngredients ??= GetPantryIngredients(repository);
    return _getPantryIngredients!;
  }

  static PantryController get controller {
    _controller ??= PantryController(getPantryIngredients: getPantryIngredients);
    return _controller!;
  }

  static void reset() {
    _dioClient = null;
    _remoteDataSource = null;
    _repository = null;
    _getPantryIngredients = null;
    _controller = null;
  }
}
