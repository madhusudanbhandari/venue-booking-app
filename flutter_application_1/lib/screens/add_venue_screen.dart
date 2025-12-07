// lib/screens/add_venue_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/venue_provider.dart';
import '../models/venue.dart';
import '../models/user.dart';
import 'package:uuid/uuid.dart';
import '../widgets/gradient_button.dart';

class AddVenueScreen extends StatefulWidget {
  const AddVenueScreen({super.key});
  @override
  State<AddVenueScreen> createState() => _AddVenueScreenState();
}

class _AddVenueScreenState extends State<AddVenueScreen> {
  final titleCtl = TextEditingController();
  final descCtl = TextEditingController();
  final locCtl = TextEditingController();
  final priceCtl = TextEditingController();
  final capCtl = TextEditingController();
  final imgCtl = TextEditingController();
  bool loading = false;
  String message = '';

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final venues = Provider.of<VenueProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Add Venue')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Card(
          elevation: 6,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                TextField(
                  controller: titleCtl,
                  decoration: InputDecoration(labelText: 'Title'),
                ),
                SizedBox(height: 8),
                TextField(
                  controller: descCtl,
                  decoration: InputDecoration(labelText: 'Description'),
                  maxLines: 3,
                ),
                SizedBox(height: 8),
                TextField(
                  controller: locCtl,
                  decoration: InputDecoration(
                    labelText: 'Location (city/area)',
                  ),
                ),
                SizedBox(height: 8),
                TextField(
                  controller: priceCtl,
                  decoration: InputDecoration(labelText: 'Price per hour'),
                ),
                SizedBox(height: 8),
                TextField(
                  controller: capCtl,
                  decoration: InputDecoration(labelText: 'Capacity'),
                ),
                SizedBox(height: 8),
                TextField(
                  controller: imgCtl,
                  decoration: InputDecoration(labelText: 'Image URL (one)'),
                  keyboardType: TextInputType.url,
                ),
                SizedBox(height: 12),
                if (message.isNotEmpty)
                  Text(message, style: TextStyle(color: Colors.green)),
                SizedBox(height: 8),
                loading
                    ? CircularProgressIndicator()
                    : GradientButton(
                        text: 'Add Venue',
                        onTap: () async {
                          if (auth.user == null ||
                              auth.user!.role != UserRole.owner) {
                            setState(
                              () => message = 'Only owners can add venues.',
                            );
                            return;
                          }
                          setState(() => loading = true);
                          final v = Venue(
                            id: Uuid().v4(),
                            ownerId: auth.user!.id,
                            title: titleCtl.text.trim(),
                            description: descCtl.text.trim(),
                            location: locCtl.text.trim(),
                            pricePerHour: double.tryParse(priceCtl.text) ?? 0.0,
                            capacity: int.tryParse(capCtl.text) ?? 0,
                            images: imgCtl.text.trim().isNotEmpty
                                ? [imgCtl.text.trim()]
                                : [],
                          );
                          await venues.addVenue(v);
                          setState(() {
                            loading = false;
                            message = 'Venue added!';
                            titleCtl.clear();
                            descCtl.clear();
                            locCtl.clear();
                            priceCtl.clear();
                            capCtl.clear();
                            imgCtl.clear();
                          });
                        },
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
