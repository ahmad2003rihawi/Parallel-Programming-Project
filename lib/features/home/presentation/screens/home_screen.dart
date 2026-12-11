import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../my_bookings/presentation/bloc/bookings_cubit.dart';
import '../../../my_bookings/presentation/bloc/bookings_state.dart';
import '../../../my_favorites/presentation/bloc/favorites_cubit.dart';
import '../../../my_favorites/presentation/bloc/favorites_state.dart';
import '../bloc/home_cubit.dart';
import '../bloc/home_state.dart';
import '../widgets/home_offer_card.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _cityController = TextEditingController();
  late final FavoritesCubit _favoritesCubit;
  late final BookingsCubit _bookingsCubit;

  @override
  void initState() {
    super.initState();
    _favoritesCubit = getIt<FavoritesCubit>()..loadFavorites();
    _bookingsCubit = getIt<BookingsCubit>();
    context.read<HomeCubit>().fetchHomeData(clearCity: true, clearType: true);
  }

  @override
  void dispose() {
    _cityController.dispose();
    _favoritesCubit.close();
    _bookingsCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return MultiBlocProvider(
      providers: [
        BlocProvider<FavoritesCubit>.value(value: _favoritesCubit),
        BlocProvider<BookingsCubit>.value(value: _bookingsCubit),
      ],
      child: BlocListener<BookingsCubit, BookingsState>(
        listener: (context, bookingState) {
          if (bookingState.errorMessage != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(bookingState.errorMessage!)));
          } else if (bookingState.successMessage != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(content: Text(bookingState.successMessage!)),
              );
          }
        },
        child: BlocConsumer<HomeCubit, HomeState>(
          listener: (context, state) {
            if (state.errorMessage != null && state.items.isNotEmpty) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
            }
          },
          builder: (context, state) {
            return Scaffold(
              backgroundColor: theme.scaffoldBackgroundColor,
              appBar: AppBar(
                backgroundColor: theme.appBarTheme.backgroundColor,
                elevation: 0,
                centerTitle: true,
                title: Text(
                  'home'.tr(),
                  style: theme.appBarTheme.titleTextStyle ??
                      AppTextStyles.font20BoldBlack.copyWith(
                        color: colorScheme.onSurface,
                      ),
                ),
              ),
              body: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                    child: TextField(
                      controller: _cityController,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                      decoration: InputDecoration(
                        hintText: 'search_by_city_hint'.tr(),
                        isDense: true,
                        suffixIcon: _cityController.text.isNotEmpty
                            ? IconButton(
                                icon: Icon(
                                  Icons.clear,
                                  color: colorScheme.onSurface.withValues(
                                    alpha: 0.7,
                                  ),
                                ),
                                onPressed: () {
                                  _cityController.clear();
                                  setState(() {});
                                  context.read<HomeCubit>().searchByCity('');
                                },
                              )
                            : Icon(
                                Icons.search,
                                color: colorScheme.onSurface.withValues(
                                  alpha: 0.7,
                                ),
                              ),
                      ),
                      onChanged: (_) => setState(() {}),
                      onSubmitted: (value) =>
                          context.read<HomeCubit>().searchByCity(value),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    child: Wrap(
                      spacing: 8,
                      children: [
                        _buildFilterChip(
                          context,
                          label: 'all'.tr(),
                          selected: state.selectedType == null,
                          onSelected: (_) =>
                              context.read<HomeCubit>().filterByType(null),
                        ),
                        _buildFilterChip(
                          context,
                          label: 'flights'.tr(),
                          selected: state.selectedType == 'Flight',
                          onSelected: (_) =>
                              context.read<HomeCubit>().filterByType('Flight'),
                        ),
                        _buildFilterChip(
                          context,
                          label: 'hotels'.tr(),
                          selected: state.selectedType == 'Hotel',
                          onSelected: (_) =>
                              context.read<HomeCubit>().filterByType('Hotel'),
                        ),
                      ],
                    ),
                  ),
                  Expanded(child: _buildBody(context, state, theme)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFilterChip(
    BuildContext context, {
    required String label,
    required bool selected,
    required ValueChanged<bool> onSelected,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ChoiceChip(
      label: Text(
        label,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: selected ? colorScheme.onSecondary : colorScheme.onSurface,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
        ),
      ),
      selected: selected,
      selectedColor: colorScheme.secondary,
      backgroundColor: theme.cardColor,
      side: BorderSide(color: theme.dividerColor),
      onSelected: onSelected,
    );
  }

  Widget _buildBody(
    BuildContext context,
    HomeState state,
    ThemeData theme,
  ) {
    final colorScheme = theme.colorScheme;

    switch (state.status) {
      case HomeStatus.initial:
      case HomeStatus.loading:
        return const Center(child: CircularProgressIndicator());

      case HomeStatus.error:
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  state.errorMessage ?? 'load_data_error'.tr(),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => context.read<HomeCubit>().fetchHomeData(),
                  child: Text('retry'.tr()),
                ),
              ],
            ),
          ),
        );

      case HomeStatus.empty:
        return RefreshIndicator(
          onRefresh: () =>
              context.read<HomeCubit>().fetchHomeData(isRefresh: true),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              const SizedBox(height: 160),
              Center(
                child: Text(
                  'no_offers_available'.tr(),
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: colorScheme.onSurface.withValues(alpha: 0.75),
                  ),
                ),
              ),
            ],
          ),
        );

      case HomeStatus.loaded:
        return RefreshIndicator(
          onRefresh: () =>
              context.read<HomeCubit>().fetchHomeData(isRefresh: true),
          child: BlocBuilder<FavoritesCubit, FavoritesState>(
            builder: (context, favState) {
              final favoriteIds = favState.items
                  .map((fav) => fav.id.toString())
                  .toSet();

              return GridView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                itemCount: state.items.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  mainAxisExtent: 255,
                ),
                itemBuilder: (context, index) {
                  final item = state.items[index];
                  final isFav = favoriteIds.contains(item.id);

                  return HomeOfferCard(
                    item: item,
                    isFavorite: isFav,
                    onTap: () {},
                    onFavoritePressed: () {
                      context.read<FavoritesCubit>().toggleFavorite(item.id);
                    },
                  );
                },
              );
            },
          ),
        );
    }
  }
}