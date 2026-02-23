import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/ingredient.dart';
import '../../domain/repositories/pantry_repository.dart';
import '../datasources/pantry_remote_datasource.dart';

class PantryRepositoryImpl implements PantryRepository {
  final PantryRemoteDataSource remoteDataSource;

  PantryRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Ingredient>>> getPantryIngredients() async {
    try {
      final ingredients = await remoteDataSource.getPantryIngredients();
      return Right(ingredients);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Error inesperado: ${e.toString()}'));
    }
  }
}
