import 'package:auto_route/auto_route.dart';
import 'package:booking_system_ui/core/di/injection.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../../core/widgets/app_text_button.dart';
import '../../../../core/widgets/box_widget.dart';
import '../bloc/favorites_cubit.dart';
import '../bloc/favorites_state.dart';
import '../widgets/favorite_item_card.dart';

@RoutePage()
class MyFavoritesScreen extends StatelessWidget {
  const MyFavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<FavoritesCubit>()..loadFavorites(),
      child: const _MyFavoritesView(),
    );
  }
}

class _MyFavoritesView extends StatefulWidget {
  const _MyFavoritesView();

  @override
  State<_MyFavoritesView> createState() => _MyFavoritesViewState();
}

class _MyFavoritesViewState extends State<_MyFavoritesView> {
  Future<void> _clearAll(BuildContext context, FavoritesState state) async {
    final cubit = context.read<FavoritesCubit>();
    final ids = state.items.map((item) => item.id).toList();
    for (final id in ids) {
      await cubit.toggleFavorite(id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return BlocConsumer<FavoritesCubit, FavoritesState>(
      listener: (context, state) {
        if (state.errorMessage != null) {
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
              'favorites'.tr(),
              style: theme.appBarTheme.titleTextStyle ??
                  AppTextStyles.font20BoldBlack.copyWith(
                    color: colorScheme.onSurface,
                  ),
            ),
            actions: [
              if (state.items.isNotEmpty)
                IconButton(
                  tooltip: 'clear_all'.tr(),
                  onPressed: state.togglingItemId != null
                      ? null
                      : () => _clearAll(context, state),
                  icon: Icon(
                    Icons.delete_outline,
                    color: theme.appBarTheme.iconTheme?.color ??
                        colorScheme.onSurface,
                  ),
                ),
            ],
          ),
          body: _buildBody(context, state, theme),
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    FavoritesState state,
    ThemeData theme,
  ) {
    final colorScheme = theme.colorScheme;

    switch (state.status) {
      case FavoritesStatus.initial:
      case FavoritesStatus.loading:
        return const Center(child: CircularProgressIndicator());
      case FavoritesStatus.error:
        return Center(
          child: Text(
            state.errorMessage ?? 'error_occurred'.tr(),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
        );
      case FavoritesStatus.empty:
        return Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: BoxWidget(
              verticalPadding: 28,
              horizontalPadding: 20,
              borderRadius: 20,
              color: theme.cardColor,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 48,
                    color: colorScheme.primary,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'no_favorites'.tr(),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'favorites_empty_subtitle'.tr(),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 18),
                  AppTextButton(
                    buttonText: 'explore_offers'.tr(),
                    backgroundColor: colorScheme.secondary,
                    textStyle: AppTextStyles.font14MediumWhite.copyWith(
                      color: colorScheme.onSecondary,
                    ),
                    borderRadius: 14,
                    buttonHeight: 46,
                    buttonWidth: double.infinity,
                    onPressed: () =>
                        AutoTabsRouter.of(context).setActiveIndex(0),
                  ),
                ],
              ),
            ),
          ),
        );
      case FavoritesStatus.loaded:
        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 110),
          itemCount: state.items.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final item = state.items[index];
            final isToggling = state.togglingItemId == item.id;
            return FavoriteItemCard(
              item: item,
              onRemove: () {
                if (!isToggling) {
                  context.read<FavoritesCubit>().toggleFavorite(item.id);
                }
              },
            );
          },
        );
    }
  }
}