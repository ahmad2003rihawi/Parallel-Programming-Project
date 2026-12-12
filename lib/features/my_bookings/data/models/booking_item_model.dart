import '../../domain/entities/booking_item_entity.dart';

class BookingItemModel extends BookingItemEntity {
  const BookingItemModel({
    required super.id,
    required super.title,
    required super.subtitle,
    required super.status,
    super.dateText,
    super.imageUrl,
    super.price,
    super.currency,
  });

  factory BookingItemModel.fromJson(Map<String, dynamic> json) {
    final rawPrice = json['price'] ?? json['totalPrice'] ?? json['amount'];
    double? parsedPrice;
    if (rawPrice is num) {
      parsedPrice = rawPrice.toDouble();
    } else if (rawPrice != null) {
      parsedPrice = double.tryParse(rawPrice.toString());
    }

    return BookingItemModel(
      id: (json['id'] ?? json['bookingId'] ?? '').toString(),
      title: (json['title'] ?? json['name'] ?? json['serviceName'] ?? '')
          .toString(),
      subtitle: (json['subtitle'] ?? json['description'] ?? json['city'] ?? '')
          .toString(),
      status: (json['status'] ?? json['bookingStatus'] ?? 'pending').toString(),
      dateText: (json['dateText'] ?? json['bookingDate'] ?? json['date'])
          ?.toString(),
      imageUrl: (json['imageUrl'] ?? json['image'] ?? json['thumbnailUrl'])
          ?.toString(),
      price: parsedPrice,
      currency: (json['currency'] ?? json['currencyCode'])?.toString(),
    );
  }
}
