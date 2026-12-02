import '../../domain/entities/booking_entity.dart';

class BookingModel extends BookingEntity {
  const BookingModel({
    required super.id,
    required super.title,
    required super.details,
    required super.dateLabel,
    required super.price,
    required super.currency,
    required super.status,
    required super.isUpcoming,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      details: (json['details'] ?? '').toString(),
      dateLabel: (json['dateLabel'] ?? '').toString(),
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      currency: (json['currency'] ?? 'SAR').toString(),
      status: _parseStatus(json['status']?.toString()),
      isUpcoming: json['isUpcoming'] == true,
    );
  }

  static BookingStatus _parseStatus(String? value) {
    switch (value) {
      case 'confirmed':
        return BookingStatus.confirmed;
      case 'completed':
        return BookingStatus.completed;
      default:
        return BookingStatus.pending;
    }
  }
}