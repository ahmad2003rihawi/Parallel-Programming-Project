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

    final rawType = json['type'] ?? json['bookingType'];
    final isFlight =
        rawType == 0 ||
        rawType == '0' ||
        rawType?.toString().toLowerCase() == 'flight';
    final isHotel =
        rawType == 1 ||
        rawType == '1' ||
        rawType?.toString().toLowerCase() == 'hotel';

    final resolvedTitle = (json['title'] ??
            json['name'] ??
            json['serviceName'] ??
            json['flightName'] ??
            json['airline'] ??
            json['hotelName'] ??
            (isFlight
                ? 'حجز طيران #${json['flightSeatId'] ?? ''}'
                : isHotel
                    ? 'حجز فندق #${json['roomId'] ?? ''}'
                    : ''))
        .toString()
        .trim();

    final fromCity = json['fromCity'] ?? json['departureCity'] ?? json['origin'];
    final toCity = json['toCity'] ?? json['arrivalCity'] ?? json['destination'];
    final routeText = (fromCity != null && toCity != null)
        ? '$fromCity ← $toCity'
        : null;

    final resolvedSubtitle = (json['subtitle'] ??
            json['description'] ??
            routeText ??
            json['city'] ??
            json['roomName'] ??
            '')
        .toString()
        .trim();

    final rawStatus = json['status'] ?? json['bookingStatus'];
    final resolvedStatus = _normalizeStatus(rawStatus);

    return BookingItemModel(
      id: (json['id'] ?? json['bookingId'] ?? '').toString(),
      title: resolvedTitle.isEmpty ? 'حجز رقم ${json['id'] ?? ''}' : resolvedTitle,
      subtitle: resolvedSubtitle,
      status: resolvedStatus,
      dateText: (json['dateText'] ??
              json['bookingDate'] ??
              json['date'] ??
              json['createdAt'])
          ?.toString(),
      imageUrl: (json['imageUrl'] ??
              json['image'] ??
              json['thumbnailUrl'] ??
              json['imagePath'])
          ?.toString(),
      price: parsedPrice,
      currency: (json['currency'] ?? json['currencyCode'] ?? 'USD')?.toString(),
    );
  }

  static String _normalizeStatus(dynamic rawStatus) {
    if (rawStatus == null) return 'confirmed';
    if (rawStatus is num) {
      switch (rawStatus.toInt()) {
        case 0:
          return 'pending';
        case 1:
          return 'confirmed';
        case 2:
          return 'cancelled';
        case 3:
          return 'completed';
        default:
          return 'confirmed';
      }
    }
    final text = rawStatus.toString().trim();
    return text.isEmpty ? 'confirmed' : text;
  }
}