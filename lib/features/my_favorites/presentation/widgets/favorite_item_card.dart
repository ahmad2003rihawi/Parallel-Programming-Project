import 'package:flutter/material.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../../core/widgets/box_widget.dart';
import '../../domain/entities/favorite_item_entity.dart';

class FavoriteItemCard extends StatelessWidget {
  final FavoriteItemEntity item;
  final VoidCallback onRemove;

  const FavoriteItemCard({
    super.key,
    required this.item,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return BoxWidget(
      verticalPadding: 14,
      horizontalPadding: 14,
      borderRadius: 16,
      borderColor: AppColors.borderGrey,
      borderWidth: 0.8,
      color: AppColors.white,
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.product,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.favorite, color: AppColors.thirdColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: AppTextStyles.font16Bold,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  item.subtitle,
                  style: AppTextStyles.font12Regular,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (item.price != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    '${item.price!.toStringAsFixed(0)} ${item.currency ?? ''}',
                    style: AppTextStyles.font14Bold.copyWith(
                      color: AppColors.secondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          IconButton(
            tooltip: 'إزالة من المفضلة',
            onPressed: onRemove,
            icon: const Icon(Icons.favorite, color: AppColors.red),
          ),
        ],
      ),
    );
  }
}
