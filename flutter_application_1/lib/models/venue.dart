// lib/models/venue.dart
import 'dart:convert';

class Venue {
  final String id;
  final String ownerId;
  final String title;
  final String description;
  final String location; // simple text location
  final double pricePerHour;
  final int capacity;
  final List<String> images; // urls or base64 strings

  Venue({
    required this.id,
    required this.ownerId,
    required this.title,
    required this.description,
    required this.location,
    required this.pricePerHour,
    required this.capacity,
    required this.images,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'ownerId': ownerId,
    'title': title,
    'description': description,
    'location': location,
    'pricePerHour': pricePerHour,
    'capacity': capacity,
    'images': images,
  };

  factory Venue.fromMap(Map<String, dynamic> m) => Venue(
    id: m['id'],
    ownerId: m['ownerId'],
    title: m['title'],
    description: m['description'],
    location: m['location'],
    pricePerHour: (m['pricePerHour'] as num).toDouble(),
    capacity: m['capacity'],
    images: List<String>.from(m['images'] ?? []),
  );

  String toJson() => json.encode(toMap());

  factory Venue.fromJson(String source) => Venue.fromMap(json.decode(source));
}
