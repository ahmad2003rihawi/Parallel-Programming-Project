import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/usecases/get_favorites_usecase.dart';
import '../../domain/usecases/toggle_favorite_usecase.dart';
import 'favorites_state.dart';

@injectable
class FavoritesCubit extends Cubit<FavoritesState> {
  final GetFavoritesUseCase getFavoritesUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;

  FavoritesCubit(this.getFavoritesUseCase, this.toggleFavoriteUseCase)
    : super(const FavoritesState());

  Future<void> loadFavorites({bool isRefresh = false}) async {
    if (isRefresh) {
      emit(state.copyWith(isRefreshing: true, clearError: true));
    } else {
      emit(state.copyWith(status: FavoritesStatus.loading, clearError: true));
    }

    final result = await getFavoritesUseCase();

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: FavoritesStatus.error,
            errorMessage: failure.message,
            isRefreshing: false,
          ),
        );
      },
      (favorites) {
        emit(
          state.copyWith(
            status: favorites.isEmpty
                ? FavoritesStatus.empty
                : FavoritesStatus.loaded,
            items: favorites,
            isRefreshing: false,
            clearError: true,
          ),
        );
      },
    );
  }

  Future<void> toggleFavorite(String itemId) async {
    emit(state.copyWith(togglingItemId: itemId, clearError: true));

    final result = await toggleFavoriteUseCase(itemId: itemId);

    await result.fold(
      (failure) async {
        emit(
          state.copyWith(clearTogglingId: true, errorMessage: failure.message),
        );
      },
      (isFav) async {
        final updatedItems = isFav
            ? state.items
            : state.items.where((item) => item.id != itemId).toList();

        emit(
          state.copyWith(
            items: updatedItems,
            status: updatedItems.isEmpty
                ? FavoritesStatus.empty
                : FavoritesStatus.loaded,
            clearTogglingId: true,
            clearError: true,
          ),
        );
      },
    );
  }
}
