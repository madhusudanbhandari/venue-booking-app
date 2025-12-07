// lib/providers/venue_provider.dart
import 'package:flutter/material.dart';
import '../models/venue.dart';
import '../services/venue_service.dart';

enum SortBy { priceAsc, priceDesc, none }

class VenueProvider extends ChangeNotifier {
  final VenueService service;
  List<Venue> _venues = [];

  VenueProvider(this.service) {
    _venues = service.getAll();
  }

  List<Venue> get venues => List.unmodifiable(_venues);

  void refresh() {
    _venues = service.getAll();
    notifyListeners();
  }

  Future<void> addVenue(Venue venue) async {
    final vs = service.getAll();
    vs.add(venue);
    await service.updateVenuesList(vs);
    refresh();
  }

  List<Venue> searchByLocation(String query) {
    final q = query.toLowerCase();
    return _venues
        .where(
          (v) =>
              v.location.toLowerCase().contains(q) ||
              v.title.toLowerCase().contains(q),
        )
        .toList();
  }

  List<Venue> sorted(SortBy sortBy) {
    final list = [..._venues];
    if (sortBy == SortBy.priceAsc) {
      list.sort((a, b) => a.pricePerHour.compareTo(b.pricePerHour));
    } else if (sortBy == SortBy.priceDesc) {
      list.sort((a, b) => b.pricePerHour.compareTo(a.pricePerHour));
    }
    return list;
  }
}
