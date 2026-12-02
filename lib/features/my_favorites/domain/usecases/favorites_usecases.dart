import 'package:booking_system_ui/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import '../../../home/domain/entities/home_item_entity.dart';
import '../repositories/favorites_repository.dart';

class GetFavoritesUseCase {
  final FavoritesRepository repository;
  const GetFavoritesUseCase(this.repository);

  Future<Either<Failure, List<HomeItemEntity>>> call() {
    return repository.getFavorites();
  }
}

class RemoveFavoriteUseCase {
  final FavoritesRepository repository;
  const RemoveFavoriteUseCase(this.repository);

  Future<Either<Failure, List<HomeItemEntity>>> call(String id) {
    return repository.removeFavorite(id);
  }
}

class ClearFavoritesUseCase {
  final FavoritesRepository repository;
  const ClearFavoritesUseCase(this.repository);

  Future<Either<Failure, List<HomeItemEntity>>> call() {
    return repository.clearFavorites();
  }
}