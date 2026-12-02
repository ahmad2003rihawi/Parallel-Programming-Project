import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../bloc/bookings_cubit.dart';
import '../bloc/bookings_state.dart';
import '../widgets/booking_card.dart';

@RoutePage()
class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key});

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<BookingsCubit>().loadBookings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: true,
        title: Text('حجوزاتي', style: AppTextStyles.font20BoldBlack),
      ),
      body: BlocConsumer<BookingsCubit, BookingsState>(
        listener: (context, state) {
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
          }
        },
        builder: (context, state) {
          final visibleBookings = state.filteredBookings;

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.secondary,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildSegmentButton(
                          label: 'القادمة',
                          selected:
                              state.selectedTab == BookingTabFilter.upcoming,
                          onTap: () => context.read<BookingsCubit>().changeTab(
                            BookingTabFilter.upcoming,
                          ),
                        ),
                      ),
                      Expanded(
                        child: _buildSegmentButton(
                          label: 'السابقة',
                          selected: state.selectedTab == BookingTabFilter.past,
                          onTap: () => context.read<BookingsCubit>().changeTab(
                            BookingTabFilter.past,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: state.status == BookingsLoadStatus.loading
                    ? const Center(child: CircularProgressIndicator())
                    : visibleBookings.isEmpty
                    ? Center(
                        child: Text(
                          state.selectedTab == BookingTabFilter.upcoming
                              ? 'لا توجد حجوزات قادمة حالياً'
                              : 'لا توجد حجوزات سابقة',
                          style: AppTextStyles.font16RegularTextcolor,
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 110),
                        itemCount: visibleBookings.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final booking = visibleBookings[index];
                          return BookingCard(
                            booking: booking,
                            onCancel: () {
                              context.read<BookingsCubit>().cancelBooking(
                                booking.id,
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('تم إلغاء الحجز')),
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSegmentButton({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: AppTextStyles.font14Bold.copyWith(
            color: selected ? AppColors.textColor : AppColors.thirdColor,
          ),
        ),
      ),
    );
  }
}