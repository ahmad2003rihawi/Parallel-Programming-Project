import 'package:dartz/dartz.dart';
import 'package:booking_system_ui/core/errors/failure.dart';
import '../entities/favorite_item_entity.dart';

abstract class FavoritesRepository {
  Future<Either<Failure, List<FavoriteItemEntity>>> getFavorites();

  Future<Either<Failure, bool>> toggleFavorite({required String itemId});
}
