enum BookingStatus { confirmed, pending, completed }

class BookingEntity {
  final String id;
  final String title;
  final String details;
  final String dateLabel;
  final double price;
  final String currency;
  final BookingStatus status;
  final bool isUpcoming;

  const BookingEntity({
    required this.id,
    required this.title,
    required this.details,
    required this.dateLabel,
    required this.price,
    required this.currency,
    required this.status,
    required this.isUpcoming,
  });
}