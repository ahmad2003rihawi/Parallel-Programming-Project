import '../../domain/entities/home_item_entity.dart';

enum HomeStatus { initial, loading, loaded, empty, error }

class HomeState {
  final HomeStatus status;
  final List<HomeItemEntity> items;
  final String? selectedCity;
  final String? selectedType; // null = الكل، "Flight" = طيران، "Hotel" = فنادق
  final String? errorMessage;
  final bool isRefreshing;

  const HomeState({
    this.status = HomeStatus.initial,
    this.items = const [],
    this.selectedCity,
    this.selectedType,
    this.errorMessage,
    this.isRefreshing = false,
  });

  HomeState copyWith({
    HomeStatus? status,
    List<HomeItemEntity>? items,
    String? selectedCity,
    bool clearCity = false,
    String? selectedType,
    bool clearType = false,
    String? errorMessage,
    bool isRefreshing = false,
  }) {
    return HomeState(
      status: status ?? this.status,
      items: items ?? this.items,
      selectedCity: clearCity ? null : (selectedCity ?? this.selectedCity),
      selectedType: clearType ? null : (selectedType ?? this.selectedType),
      errorMessage: errorMessage,
      isRefreshing: isRefreshing,
    );
  }
}
