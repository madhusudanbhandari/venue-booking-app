// lib/services/venue_service.dart
import 'package:uuid/uuid.dart';
import '../models/venue.dart';
import 'local_storage_service.dart';

class VenueService {
  final LocalStorageService storage;
  final _uuid = Uuid();

  VenueService(this.storage);

  List<Venue> getAll() =>
      storage.getVenues().map((m) => Venue.fromMap(m)).toList();

  Future<Venue> addVenue({
    required String ownerId,
    required String title,
    required String description,
    required String location,
    required double pricePerHour,
    required int capacity,
    required List<String> images,
  }) async {
    final venue = Venue(
      id: _uuid.v4(),
      ownerId: ownerId,
      title: title,
      description: description,
      location: location,
      pricePerHour: pricePerHour,
      capacity: capacity,
      images: images,
    );
    final list = storage.getVenues();
    list.add(venue.toMap());
    await storage.saveVenues(list);
    return venue;
  }

  Future<void> updateVenuesList(List<Venue> venues) async {
    await storage.saveVenues(venues.map((v) => v.toMap()).toList());
  }
}
