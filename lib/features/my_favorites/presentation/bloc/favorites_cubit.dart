import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/usecases/get_favorites_usecase.dart';
import '../../domain/usecases/toggle_favorite_usecase.dart';
import 'favorites_state.dart';

@injectable
class FavoritesCubit extends Cubit<FavoritesState> {
  final GetFavoritesUseCase getFavoritesUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;

  FavoritesCubit({
    required this.getFavoritesUseCase,
    required this.toggleFavoriteUseCase,
  }) : super(const FavoritesState());

  Future<void> loadFavorites({bool isRefresh = false}) async {
    emit(
      state.copyWith(
        status: isRefresh && state.items.isNotEmpty
            ? FavoritesStatus.loaded
            : FavoritesStatus.loading,
        isRefreshing: isRefresh,
        clearError: true,
      ),
    );

    final result = await getFavoritesUseCase();
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: FavoritesStatus.error,
          errorMessage: failure.message,
          isRefreshing: false,
        ),
      ),
      (items) => emit(
        state.copyWith(
          status: items.isEmpty
              ? FavoritesStatus.empty
              : FavoritesStatus.loaded,
          items: items,
          isRefreshing: false,
          clearError: true,
        ),
      ),
    );
  }

  Future<void> toggleFavorite(String itemId) async {
    emit(state.copyWith(togglingItemId: itemId, clearError: true));

    final result = await toggleFavoriteUseCase(itemId: itemId);

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: FavoritesStatus.error,
          errorMessage: failure.message,
          clearTogglingId: true,
        ),
      ),
      (_) async {
        emit(state.copyWith(clearTogglingId: true));
        await loadFavorites(isRefresh: true);
      },
    );
  }
}