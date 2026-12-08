import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/usecases/get_home_data_usecase.dart';
import 'home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final GetHomeDataUseCase getHomeDataUseCase;

  HomeCubit(this.getHomeDataUseCase) : super(const HomeState());

  Future<void> fetchHomeData({
    String? city,
    bool clearCity = false,
    String? type,
    bool clearType = false,
    bool isRefresh = false,
  }) async {
    final targetCity = clearCity
        ? null
        : (city?.trim().isEmpty == true
              ? null
              : (city?.trim() ?? state.selectedCity));
    final targetType = clearType ? null : (type ?? state.selectedType);

    if (isRefresh) {
      emit(
        state.copyWith(
          selectedCity: targetCity,
          clearCity: targetCity == null,
          selectedType: targetType,
          clearType: targetType == null,
          isRefreshing: true,
          errorMessage: null,
        ),
      );
    } else {
      emit(
        state.copyWith(
          status: HomeStatus.loading,
          selectedCity: targetCity,
          clearCity: targetCity == null,
          selectedType: targetType,
          clearType: targetType == null,
          errorMessage: null,
        ),
      );
    }

    final result = await getHomeDataUseCase(city: targetCity, type: targetType);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: state.items.isEmpty ? HomeStatus.error : HomeStatus.loaded,
            errorMessage: failure.message,
            isRefreshing: false,
          ),
        );
      },
      (items) {
        emit(
          state.copyWith(
            status: items.isEmpty ? HomeStatus.empty : HomeStatus.loaded,
            items: items,
            errorMessage: null,
            isRefreshing: false,
          ),
        );
      },
    );
  }

  Future<void> filterByType(String? type) async {
    await fetchHomeData(type: type, clearType: type == null);
  }

  Future<void> searchByCity(String city) async {
    final trimmed = city.trim();
    await fetchHomeData(
      city: trimmed.isEmpty ? null : trimmed,
      clearCity: trimmed.isEmpty,
    );
  }
}
