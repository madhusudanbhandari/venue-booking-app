// lib/screens/bookings_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/booking_provider.dart';
import '../providers/auth_provider.dart';
import '../models/booking.dart';
// ignore: unused_import
import '../services/local_storage_service.dart';
import 'package:intl/intl.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookingProv = Provider.of<BookingProvider>(context);
    final auth = Provider.of<AuthProvider>(context);

    final List<Booking> all = bookingProv.bookings;
    final my = auth.user == null
        ? []
        : all
              .where(
                (b) =>
                    b.clientId == auth.user!.id ||
                    b.venueId.startsWith(auth.user!.id),
              )
              .toList();

    return Scaffold(
      appBar: AppBar(title: Text('Bookings')),
      body: my.isEmpty
          ? Center(child: Text('No bookings yet'))
          : ListView.builder(
              itemCount: my.length,
              itemBuilder: (_, i) {
                final b = my[i];
                return ListTile(
                  title: Text(
                    'Booking on ${DateFormat.yMMMd().format(b.date)}',
                  ),
                  subtitle: Text(
                    'Hours: ${b.hours} • Amount: ${NumberFormat.simpleCurrency(decimalDigits: 0).format(b.totalAmount)}',
                  ),
                  trailing: b.paid
                      ? Icon(Icons.check_circle, color: Colors.green)
                      : Icon(Icons.pending),
                );
              },
            ),
    );
  }
}
