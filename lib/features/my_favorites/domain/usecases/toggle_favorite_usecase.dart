import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:booking_system_ui/core/errors/failure.dart';
import '../repositories/favorites_repository.dart';

@lazySingleton
class ToggleFavoriteUseCase {
  final FavoritesRepository repository;

  const ToggleFavoriteUseCase(this.repository);

  Future<Either<Failure, bool>> call({required String itemId}) {
    return repository.toggleFavorite(itemId: itemId);
  }
}
