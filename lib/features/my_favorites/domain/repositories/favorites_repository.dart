import 'package:booking_system_ui/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import '../../../home/domain/entities/home_item_entity.dart';

abstract class FavoritesRepository {
  Future<Either<Failure, List<HomeItemEntity>>> getFavorites();
  Future<Either<Failure, List<HomeItemEntity>>> removeFavorite(String id);
  Future<Either<Failure, List<HomeItemEntity>>> clearFavorites();
}