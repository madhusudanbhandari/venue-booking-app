// lib/screens/venue_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/venue.dart';
import '../models/user.dart';
import '../providers/auth_provider.dart';
import '../providers/booking_provider.dart';
import '../widgets/gradient_button.dart';
import 'package:intl/intl.dart';

class VenueDetailScreen extends StatefulWidget {
  final Venue venue;
  const VenueDetailScreen({Key? key, required this.venue}) : super(key: key);

  @override
  State<VenueDetailScreen> createState() => _VenueDetailScreenState();
}

class _VenueDetailScreenState extends State<VenueDetailScreen> {
  DateTime? pickedDate;
  int hours = 3;
  bool processing = false;
  String message = '';

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final bookingProv = Provider.of<BookingProvider>(context);

    final price = widget.venue.pricePerHour;
    final total = price * hours;

    return Scaffold(
      appBar: AppBar(title: Text(widget.venue.title)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (widget.venue.images.isNotEmpty)
              SizedBox(
                height: 230,
                child: PageView(
                  children: widget.venue.images
                      .map((i) => Image.network(i, fit: BoxFit.cover))
                      .toList(),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.venue.title,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.place_outlined, size: 18),
                      SizedBox(width: 6),
                      Text(widget.venue.location),
                    ],
                  ),
                  SizedBox(height: 6),
                  Text(widget.venue.description),
                  SizedBox(height: 12),
                  Text('Capacity: ${widget.venue.capacity} people'),
                  SizedBox(height: 12),
                  Text(
                    'Price: ${NumberFormat.simpleCurrency(decimalDigits: 0).format(price)}/hour',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 12),
                  Divider(),
                  SizedBox(height: 8),
                  Text(
                    'Choose date & hours for booking',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: Icon(Icons.calendar_today),
                          label: Text(
                            pickedDate == null
                                ? 'Pick date'
                                : DateFormat.yMMMd().format(pickedDate!),
                          ),
                          onPressed: () async {
                            final now = DateTime.now();
                            final d = await showDatePicker(
                              context: context,
                              initialDate: now.add(Duration(days: 1)),
                              firstDate: now,
                              lastDate: now.add(Duration(days: 365)),
                            );
                            if (d != null) setState(() => pickedDate = d);
                          },
                        ),
                      ),
                      SizedBox(width: 10),
                      Container(
                        width: 120,
                        child: TextField(
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(labelText: 'Hours'),
                          controller: TextEditingController(
                            text: hours.toString(),
                          ),
                          onChanged: (v) =>
                              setState(() => hours = int.tryParse(v) ?? 1),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Total: ${NumberFormat.simpleCurrency(decimalDigits: 0).format(total)}',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  if (message.isNotEmpty)
                    Text(message, style: TextStyle(color: Colors.green)),
                  SizedBox(height: 8),
                  if (auth.user == null)
                    Text(
                      'Login or register as a client to book.',
                      style: TextStyle(color: Colors.red),
                    )
                  else if (auth.user!.role == UserRole.owner)
                    Text(
                      'Owners cannot book their own venue.',
                      style: TextStyle(color: Colors.orange),
                    )
                  else
                    processing
                        ? CircularProgressIndicator()
                        : GradientButton(
                            text: 'Book & Pay',
                            onTap: () async {
                              if (pickedDate == null) {
                                setState(
                                  () => message =
                                      'Please pick a date for booking.',
                                );
                                return;
                              }
                              setState(() {
                                processing = true;
                                message = '';
                              });
                              // Create booking
                              final b = await bookingProv.createBooking(
                                venueId: widget.venue.id,
                                clientId: auth.user!.id,
                                date: pickedDate!,
                                hours: hours,
                                totalAmount: total,
                              );
                              // Simulate payment
                              await Future.delayed(Duration(seconds: 1));
                              await bookingProv.payBooking(b.id);
                              setState(() {
                                processing = false;
                                message = 'Booked & Paid successfully!';
                              });
                            },
                          ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
