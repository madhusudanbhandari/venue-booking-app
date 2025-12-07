// lib/providers/booking_provider.dart
import 'package:flutter/material.dart';
import '../models/booking.dart';
import '../services/booking_service.dart';

class BookingProvider extends ChangeNotifier {
  final BookingService service;
  List<Booking> _bookings = [];

  BookingProvider(this.service) {
    _bookings = service.getAll();
  }

  List<Booking> get bookings => List.unmodifiable(_bookings);

  void refresh() {
    _bookings = service.getAll();
    notifyListeners();
  }

  Future<Booking> createBooking({
    required String venueId,
    required String clientId,
    required DateTime date,
    required int hours,
    required double totalAmount,
  }) async {
    final b = await service.createBooking(
      venueId: venueId,
      clientId: clientId,
      date: date,
      hours: hours,
      totalAmount: totalAmount,
    );
    refresh();
    return b;
  }

  Future<void> payBooking(String bookingId) async {
    await service.markPaid(bookingId);
    refresh();
  }
}
