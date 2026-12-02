import 'package:auto_route/auto_route.dart';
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
class MyFavoritesScreen extends StatefulWidget {
  const MyFavoritesScreen({super.key});

  @override
  State<MyFavoritesScreen> createState() => _MyFavoritesScreenState();
}

class _MyFavoritesScreenState extends State<MyFavoritesScreen> {
  @override
  void initState() {
    super.initState();
    context.read<FavoritesCubit>().loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.primary,
          appBar: AppBar(
            backgroundColor: AppColors.primary,
            elevation: 0,
            centerTitle: true,
            title: Text('المفضلة', style: AppTextStyles.font20BoldBlack),
            actions: [
              if (state.items.isNotEmpty)
                IconButton(
                  tooltip: 'مسح الكل',
                  onPressed: () => context.read<FavoritesCubit>().clearAll(),
                  icon: const Icon(
                    Icons.delete_outline,
                    color: AppColors.textColor,
                  ),
                ),
            ],
          ),
          body: _buildBody(context, state),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, FavoritesState state) {
    switch (state.status) {
      case FavoritesStatus.initial:
      case FavoritesStatus.loading:
        return const Center(child: CircularProgressIndicator());
      case FavoritesStatus.error:
        return Center(child: Text(state.errorMessage ?? 'حدث خطأ'));
      case FavoritesStatus.empty:
        return Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: BoxWidget(
              verticalPadding: 28,
              horizontalPadding: 20,
              borderRadius: 20,
              color: AppColors.white,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.favorite_border,
                    size: 48,
                    color: AppColors.thirdColor,
                  ),
                  const SizedBox(height: 12),
                  Text('لا توجد عناصر في المفضلة', style: AppTextStyles.font18Bold),
                  const SizedBox(height: 6),
                  Text(
                    'احفظ الخيارات التي تعجبك للوصول إليها بسرعة لاحقاً.',
                    style: AppTextStyles.font14Regular.copyWith(color: AppColors.grey),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 18),
                  AppTextButton(
                    buttonText: 'استكشاف العروض',
                    backgroundColor: AppColors.secondary,
                    textStyle: AppTextStyles.font14MediumWhite.copyWith(
                      color: AppColors.thirdColor,
                    ),
                    borderRadius: 14,
                    buttonHeight: 46,
                    buttonWidth: double.infinity,
                    onPressed: () => AutoTabsRouter.of(context).setActiveIndex(0),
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
            return FavoriteItemCard(
              item: item,
              onRemove: () =>
                  context.read<FavoritesCubit>().removeFavorite(item.id),
            );
          },
        );
    }
  }
}