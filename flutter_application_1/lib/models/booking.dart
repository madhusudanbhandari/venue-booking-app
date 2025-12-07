// lib/models/booking.dart
import 'dart:convert';

class Booking {
  final String id;
  final String venueId;
  final String clientId;
  final DateTime date;
  final int hours;
  final double totalAmount;
  final bool paid;

  Booking({
    required this.id,
    required this.venueId,
    required this.clientId,
    required this.date,
    required this.hours,
    required this.totalAmount,
    required this.paid,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'venueId': venueId,
    'clientId': clientId,
    'date': date.toIso8601String(),
    'hours': hours,
    'totalAmount': totalAmount,
    'paid': paid,
  };

  factory Booking.fromMap(Map<String, dynamic> m) => Booking(
    id: m['id'],
    venueId: m['venueId'],
    clientId: m['clientId'],
    date: DateTime.parse(m['date']),
    hours: m['hours'],
    totalAmount: (m['totalAmount'] as num).toDouble(),
    paid: m['paid'] ?? false,
  );

  String toJson() => json.encode(toMap());
  factory Booking.fromJson(String s) => Booking.fromMap(json.decode(s));
}
