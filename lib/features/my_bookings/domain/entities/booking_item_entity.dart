class BookingItemEntity {
  final String id;
  final String title;
  final String subtitle;
  final String status;
  final String? dateText;
  final String? imageUrl;
  final double? price;
  final String? currency;

  const BookingItemEntity({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.status,
    this.dateText,
    this.imageUrl,
    this.price,
    this.currency,
  });
}
