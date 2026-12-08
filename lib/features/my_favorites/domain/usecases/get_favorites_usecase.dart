import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:booking_system_ui/core/errors/failure.dart';
import '../entities/favorite_item_entity.dart';
import '../repositories/favorites_repository.dart';

@lazySingleton
class GetFavoritesUseCase {
  final FavoritesRepository repository;

  const GetFavoritesUseCase(this.repository);

  Future<Either<Failure, List<FavoriteItemEntity>>> call() {
    return repository.getFavorites();
  }
}
