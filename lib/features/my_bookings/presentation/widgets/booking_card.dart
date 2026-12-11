import 'package:flutter/material.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../../core/widgets/box_widget.dart';
import '../../domain/entities/booking_item_entity.dart';

class BookingCard extends StatelessWidget {
  final BookingItemEntity booking;
  final VoidCallback? onCancel;
  final VoidCallback? onDelete;
  final bool isDeleting;

  const BookingCard({
    super.key,
    required this.booking,
    this.onCancel,
    this.onDelete,
    this.isDeleting = false,
  });

  (String, Color) get _statusBadge {
    switch (booking.status.toLowerCase()) {
      case 'confirmed':
      case 'upcoming':
        return ('مؤكد', AppColors.success);
      case 'pending':
        return ('قيد المراجعة', AppColors.thirdColor);
      case 'cancelled':
      case 'canceled':
        return ('ملغي', AppColors.red);
      case 'completed':
      case 'past':
      default:
        return ('مكتمل', AppColors.secondary);
    }
  }

  bool get _isUpcoming {
    final normalized = booking.status.toLowerCase();
    return normalized != 'past' &&
        normalized != 'completed' &&
        normalized != 'cancelled' &&
        normalized != 'canceled';
  }

  @override
  Widget build(BuildContext context) {
    final (statusLabel, statusColor) = _statusBadge;
    final formattedPrice = booking.price != null
        ? '${booking.price!.toStringAsFixed(0)} ${booking.currency ?? ''}'
              .trim()
        : '';

    return BoxWidget(
      verticalPadding: 14,
      horizontalPadding: 16,
      borderRadius: 16,
      borderColor: AppColors.borderGrey,
      borderWidth: 0.8,
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(booking.title, style: AppTextStyles.font16Bold),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  statusLabel,
                  style: AppTextStyles.font12Bold.copyWith(color: statusColor),
                ),
              ),
            ],
          ),
          if (booking.subtitle.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              booking.subtitle,
              style: AppTextStyles.font14Regular.copyWith(
                color: AppColors.grey,
              ),
            ),
          ],
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    size: 15,
                    color: AppColors.secondary,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    booking.dateText ?? '',
                    style: AppTextStyles.font12Medium,
                  ),
                ],
              ),
              if (formattedPrice.isNotEmpty)
                Text(
                  formattedPrice,
                  style: AppTextStyles.font14Bold.copyWith(
                    color: AppColors.secondary,
                  ),
                ),
            ],
          ),
          if ((_isUpcoming && onCancel != null) || onDelete != null) ...[
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (_isUpcoming && onCancel != null)
                  TextButton(
                    onPressed: onCancel,
                    child: Text(
                      'إلغاء الحجز',
                      style: AppTextStyles.font12Bold.copyWith(
                        color: AppColors.secondary,
                      ),
                    ),
                  ),
                if (onDelete != null)
                  TextButton.icon(
                    onPressed: isDeleting ? null : onDelete,
                    icon: isDeleting
                        ? const SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(
                            Icons.delete_outline_rounded,
                            size: 18,
                            color: AppColors.red,
                          ),
                    label: Text(
                      'حذف',
                      style: AppTextStyles.font12Bold.copyWith(
                        color: AppColors.red,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}