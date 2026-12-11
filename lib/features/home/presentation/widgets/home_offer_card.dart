import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../my_favorites/presentation/bloc/favorites_cubit.dart';
import '../../../my_favorites/presentation/bloc/favorites_state.dart';
import '../../domain/entities/home_item_entity.dart';

class HomeOfferCard extends StatelessWidget {
  final HomeItemEntity item;
  final VoidCallback? onTap;
  final VoidCallback? onBookPressed;
  final VoidCallback? onFavoritePressed;
  final bool isFavorite;

  const HomeOfferCard({
    super.key,
    required this.item,
    this.onTap,
    this.onBookPressed,
    this.onFavoritePressed,
    this.isFavorite = false,
  });

  bool get _isFlight {
    final idLower = item.id.toLowerCase();
    if (idLower.startsWith('flight')) return true;
    if (idLower.startsWith('hotel')) return false;
    return item.subtitle.contains('←');
  }

  void _handleFavoriteTap(BuildContext context) {
    if (onFavoritePressed != null) {
      onFavoritePressed!();
      return;
    }

    context.read<FavoritesCubit>().toggleFavorite(item.id);
  }

  @override
  Widget build(BuildContext context) {
    final accentColor = _isFlight
        ? const Color(0xFF1E5F74)
        : const Color(0xFF2E5A44);

    final formattedPrice = item.price != null
        ? '${item.price!.toStringAsFixed(0)} ${item.currency ?? 'USD'}'
        : 'حسب الاختيار';

    return Card(
      elevation: 1.5,
      margin: EdgeInsets.zero,
      color: const Color(0xFFF7F2E7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: accentColor.withValues(alpha: 0.16), width: 1),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              // الصف العلوي: شارة النوع + زر المفضلة
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: accentColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _isFlight
                              ? Icons.flight_takeoff_rounded
                              : Icons.hotel_rounded,
                          size: 16,
                          color: accentColor,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _isFlight ? 'رحلة طيران' : 'عرض فندقي',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: accentColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  BlocConsumer<FavoritesCubit, FavoritesState>(
                    listener: (context, state) {
                      if (state.status == FavoritesStatus.error &&
                          state.errorMessage != null) {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(content: Text(state.errorMessage!)),
                          );
                      }
                    },
                    builder: (context, state) {
                      final activeFavorite = state.items.isNotEmpty
                          ? state.items.any(
                              (fav) => fav.id.toString() == item.id,
                            )
                          : isFavorite;

                      return IconButton(
                        onPressed: () => _handleFavoriteTap(context),
                        visualDensity: VisualDensity.compact,
                        icon: Icon(
                          activeFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: activeFavorite
                              ? Colors.redAccent
                              : Colors.grey[700],
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // العنوان والتفاصيل الفرعية
              Text(
                item.title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F2421),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item.subtitle,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),

              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Divider(height: 1, thickness: 0.8),
              ),

              // الصف السفلي: السعر + زر الحجز
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          formattedPrice,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: accentColor,
                          ),
                        ),
                        Text(
                          _isFlight
                              ? 'سعر المقعد يبدأ من'
                              : 'سعر الليلة يبدأ من',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Flexible(
                    child: Material(
                      color: accentColor,
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        onTap: onBookPressed,
                        borderRadius: BorderRadius.circular(12),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.bookmark_add_outlined,
                                size: 18,
                                color: Colors.white,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'احجز الآن',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}