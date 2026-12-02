import 'package:booking_system_ui/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import '../../../home/domain/entities/home_item_entity.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../datasources/favorites_local_datasource.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesLocalDataSource localDataSource;
  const FavoritesRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, List<HomeItemEntity>>> getFavorites() async {
    try {
      return Right(await localDataSource.getFavorites());
    } catch (e) {
      return Left(CacheFailure(message: 'تعذر تحميل المفضلة: $e'));
    }
  }

  @override
  Future<Either<Failure, List<HomeItemEntity>>> removeFavorite(String id) async {
    try {
      return Right(await localDataSource.removeFavorite(id));
    } catch (e) {
      return Left(CacheFailure(message: 'تعذر حذف العنصر: $e'));
    }
  }

  @override
  Future<Either<Failure, List<HomeItemEntity>>> clearFavorites() async {
    try {
      return Right(await localDataSource.clearFavorites());
    } catch (e) {
      return Left(CacheFailure(message: 'تعذر مسح المفضلة: $e'));
    }
  }
}