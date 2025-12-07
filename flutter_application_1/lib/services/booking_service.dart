// lib/services/booking_service.dart
import 'package:uuid/uuid.dart';
import '../models/booking.dart';
import 'local_storage_service.dart';

class BookingService {
  final LocalStorageService storage;
  final _uuid = Uuid();
  BookingService(this.storage);

  List<Booking> getAll() =>
      storage.getBookings().map((m) => Booking.fromMap(m)).toList();

  Future<Booking> createBooking({
    required String venueId,
    required String clientId,
    required DateTime date,
    required int hours,
    required double totalAmount,
  }) async {
    final booking = Booking(
      id: _uuid.v4(),
      venueId: venueId,
      clientId: clientId,
      date: date,
      hours: hours,
      totalAmount: totalAmount,
      paid: false,
    );
    final list = storage.getBookings();
    list.add(booking.toMap());
    await storage.saveBookings(list);
    return booking;
  }

  Future<void> markPaid(String bookingId) async {
    final bookings = storage.getBookings();
    for (var b in bookings) {
      if (b['id'] == bookingId) {
        b['paid'] = true;
      }
    }
    await storage.saveBookings(bookings);
  }
}
