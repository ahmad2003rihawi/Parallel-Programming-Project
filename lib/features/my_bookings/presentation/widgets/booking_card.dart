import 'package:flutter/material.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../../core/widgets/box_widget.dart';
import '../../domain/entities/booking_entity.dart';

class BookingCard extends StatelessWidget {
  final BookingEntity booking;
  final VoidCallback? onCancel;

  const BookingCard({
    super.key,
    required this.booking,
    this.onCancel,
  });

  (String, Color) get _statusBadge {
    switch (booking.status) {
      case BookingStatus.confirmed:
        return ('مؤكد', AppColors.success);
      case BookingStatus.pending:
        return ('قيد المراجعة', AppColors.thirdColor);
      case BookingStatus.completed:
        return ('مكتمل', AppColors.secondary);
    }
  }

  @override
  Widget build(BuildContext context) {
    final (statusLabel, statusColor) = _statusBadge;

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
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
          const SizedBox(height: 6),
          Text(
            booking.details,
            style: AppTextStyles.font14Regular.copyWith(color: AppColors.grey),
          ),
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
                  Text(booking.dateLabel, style: AppTextStyles.font12Medium),
                ],
              ),
              Text(
                '${booking.price.toStringAsFixed(0)} ${booking.currency}',
                style: AppTextStyles.font14Bold.copyWith(
                  color: AppColors.secondary,
                ),
              ),
            ],
          ),
          if (booking.isUpcoming && onCancel != null) ...[
            const SizedBox(height: 10),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: onCancel,
                child: Text(
                  'إلغاء الحجز',
                  style: AppTextStyles.font12Bold.copyWith(color: AppColors.red),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}