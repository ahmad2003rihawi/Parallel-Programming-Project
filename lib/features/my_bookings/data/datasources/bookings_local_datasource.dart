import '../../domain/entities/booking_entity.dart';
import '../models/booking_model.dart';

abstract class BookingsLocalDataSource {
  Future<List<BookingModel>> getBookings();
  Future<List<BookingModel>> cancelBooking(String id);
}

class BookingsLocalDataSourceImpl implements BookingsLocalDataSource {
  final List<BookingModel> _bookings = [
    const BookingModel(
      id: 'bk-101',
      title: 'حجز فندق الواحة',
      details: 'غرفة مزدوجة • ليلتان • الرياض',
      dateLabel: '10 - 12 ديسمبر',
      price: 900,
      currency: 'SAR',
      status: BookingStatus.confirmed,
      isUpcoming: true,
    ),
    const BookingModel(
      id: 'bk-102',
      title: 'تذكرة سفر ذهاب وعودة',
      details: 'الرحلة #SV-408 • الرياض - جدة',
      dateLabel: '18 ديسمبر',
      price: 640,
      currency: 'SAR',
      status: BookingStatus.pending,
      isUpcoming: true,
    ),
    const BookingModel(
      id: 'bk-090',
      title: 'إقامة نهاية الأسبوع',
      details: 'جناح خاص • ليلة واحدة',
      dateLabel: '15 نوفمبر',
      price: 520,
      currency: 'SAR',
      status: BookingStatus.completed,
      isUpcoming: false,
    ),
  ];

  @override
  Future<List<BookingModel>> getBookings() async => List.unmodifiable(_bookings);

  @override
  Future<List<BookingModel>> cancelBooking(String id) async {
    _bookings.removeWhere((b) => b.id == id);
    return List.unmodifiable(_bookings);
  }
}