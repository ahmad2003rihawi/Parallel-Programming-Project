import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/favorites_usecases.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final GetFavoritesUseCase getFavoritesUseCase;
  final RemoveFavoriteUseCase removeFavoriteUseCase;
  final ClearFavoritesUseCase clearFavoritesUseCase;

  FavoritesCubit({
    required this.getFavoritesUseCase,
    required this.removeFavoriteUseCase,
    required this.clearFavoritesUseCase,
  }) : super(const FavoritesState());

  Future<void> loadFavorites() async {
    emit(state.copyWith(status: FavoritesStatus.loading, errorMessage: null));
    final result = await getFavoritesUseCase();
    result.fold(
      (failure) => emit(
        state.copyWith(status: FavoritesStatus.error, errorMessage: failure.message),
      ),
      (items) => emit(
        state.copyWith(
          status: items.isEmpty ? FavoritesStatus.empty : FavoritesStatus.loaded,
          items: items,
        ),
      ),
    );
  }

  Future<void> removeFavorite(String id) async {
    final result = await removeFavoriteUseCase(id);
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (items) => emit(
        state.copyWith(
          status: items.isEmpty ? FavoritesStatus.empty : FavoritesStatus.loaded,
          items: items,
        ),
      ),
    );
  }

  Future<void> clearAll() async {
    final result = await clearFavoritesUseCase();
    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (_) => emit(state.copyWith(status: FavoritesStatus.empty, items: const [])),
    );
  }
}