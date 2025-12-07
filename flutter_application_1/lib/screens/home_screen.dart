// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/venue_provider.dart';
import '../widgets/venue_card.dart'; // Make sure this path is correct and VenueCard is defined in this file
import 'venue_detail_screen.dart';
import 'add_venue_screen.dart';
import 'bookings_screen.dart';
import '../models/venue.dart';
import '../models/user.dart';
import '../providers/booking_provider.dart';
// ignore: unused_import
import '../widgets/gradient_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String query = '';
  SortBy sortBy = SortBy.none;

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final venueProv = Provider.of<VenueProvider>(context);
    // ignore: unused_local_variable
    final bookingProv = Provider.of<BookingProvider>(context);

    List<Venue> items = venueProv.venues;
    if (query.isNotEmpty) items = venueProv.searchByLocation(query);
    if (sortBy != SortBy.none) items = venueProv.sorted(sortBy);

    return Scaffold(
      appBar: AppBar(
        title: Text('VenueHub'),
        actions: [
          IconButton(
            icon: Icon(Icons.event_note),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => BookingsScreen()),
            ),
          ),
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              auth.logout();
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      floatingActionButton: auth.user?.role == UserRole.owner
          ? FloatingActionButton(
              child: Icon(Icons.add),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AddVenueScreen()),
              ),
            )
          : null,
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            color: Colors.indigo.withOpacity(0.05),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: (v) => setState(() => query = v),
                    decoration: InputDecoration(
                      hintText: 'Search by location or title',
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                DropdownButton<SortBy>(
                  value: sortBy,
                  items: [
                    DropdownMenuItem(child: Text('None'), value: SortBy.none),
                    DropdownMenuItem(
                      child: Text('Price ↑'),
                      value: SortBy.priceAsc,
                    ),
                    DropdownMenuItem(
                      child: Text('Price ↓'),
                      value: SortBy.priceDesc,
                    ),
                  ],
                  onChanged: (v) => setState(() => sortBy = v ?? SortBy.none),
                ),
              ],
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? Center(
                    child: Text(
                      'No venues found. Owners can add venues by tapping +.',
                    ),
                  )
                : ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, i) => VenueCard(
                      venue: items[i],
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => VenueDetailScreen(venue: items[i]),
                        ),
                      ),
                    ),
                  ),
          ),
          if (auth.user?.role == UserRole.owner)
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: 'Hello ${auth.user?.name}, '),
                    TextSpan(
                      text: 'you can add & manage your venues.',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
