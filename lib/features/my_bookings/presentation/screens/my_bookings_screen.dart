import 'package:auto_route/auto_route.dart';
import 'package:booking_system_ui/core/di/injection.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/styles/app_text_styles.dart';
import '../../domain/entities/booking_item_entity.dart';
import '../bloc/bookings_cubit.dart';
import '../bloc/bookings_state.dart';
import '../widgets/booking_card.dart';

enum BookingTabFilter { upcoming, past }

@RoutePage()
class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<BookingsCubit>()..fetchBookings(),
      child: const _MyBookingsView(),
    );
  }
}

class _MyBookingsView extends StatefulWidget {
  const _MyBookingsView();

  @override
  State<_MyBookingsView> createState() => _MyBookingsViewState();
}

class _MyBookingsViewState extends State<_MyBookingsView> {
  BookingTabFilter _selectedTab = BookingTabFilter.upcoming;

  List<BookingItemEntity> _filterBookings(List<BookingItemEntity> items) {
    return items.where((item) {
      final normalized = item.status.toLowerCase();
      final isPast =
          normalized == 'past' ||
          normalized == 'completed' ||
          normalized == 'cancelled' ||
          normalized == 'canceled';
      return _selectedTab == BookingTabFilter.past ? isPast : !isPast;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'my_bookings'.tr(),
          style: theme.appBarTheme.titleTextStyle ??
              AppTextStyles.font20BoldBlack.copyWith(
                color: colorScheme.onSurface,
              ),
        ),
      ),
      body: BlocConsumer<BookingsCubit, BookingsState>(
        listener: (context, state) {
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(state.errorMessage!)));
          } else if (state.successMessage != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(state.successMessage!)));
          }
        },
        builder: (context, state) {
          final visibleBookings = _filterBookings(state.items);
          final isInitialLoading =
              state.status == BookingsStatus.loading && state.items.isEmpty;

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: colorScheme.secondary,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildSegmentButton(
                          label: 'upcoming'.tr(),
                          selected: _selectedTab == BookingTabFilter.upcoming,
                          theme: theme,
                          onTap: () => setState(() {
                            _selectedTab = BookingTabFilter.upcoming;
                          }),
                        ),
                      ),
                      Expanded(
                        child: _buildSegmentButton(
                          label: 'past'.tr(),
                          selected: _selectedTab == BookingTabFilter.past,
                          theme: theme,
                          onTap: () => setState(() {
                            _selectedTab = BookingTabFilter.past;
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: isInitialLoading
                    ? const Center(child: CircularProgressIndicator())
                    : visibleBookings.isEmpty
                    ? Center(
                        child: Text(
                          _selectedTab == BookingTabFilter.upcoming
                              ? 'no_upcoming_bookings'.tr()
                              : 'no_past_bookings'.tr(),
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: colorScheme.onSurface.withValues(alpha: 0.75),
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 110),
                        itemCount: visibleBookings.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final booking = visibleBookings[index];
                          final isCancelling =
                              state.cancellingBookingId == booking.id;
                          final isDeleting =
                              state.deletingBookingId == booking.id;

                          return BookingCard(
                            booking: booking,
                            isDeleting: isDeleting,
                            onCancel: isCancelling || isDeleting
                                ? null
                                : () async {
                                    await context
                                        .read<BookingsCubit>()
                                        .cancelBooking(booking.id);
                                  },
                            onDelete: isDeleting || isCancelling
                                ? null
                                : () async {
                                    await context
                                        .read<BookingsCubit>()
                                        .deleteBooking(booking.id);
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
    required ThemeData theme,
    required VoidCallback onTap,
  }) {
    final colorScheme = theme.colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? theme.scaffoldBackgroundColor : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: AppTextStyles.font14Bold.copyWith(
            color: selected ? colorScheme.onSurface : colorScheme.primary,
          ),
        ),
      ),
    );
  }
}