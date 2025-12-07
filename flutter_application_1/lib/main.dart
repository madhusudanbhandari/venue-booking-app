import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/user.dart';
import 'services/local_storage_service.dart';
import 'services/auth_service.dart';
import 'services/venue_service.dart';
import 'services/booking_service.dart';
import 'providers/auth_provider.dart';
import 'providers/venue_provider.dart';
import 'providers/booking_provider.dart';
import 'screens/splash_screens.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/register_screen.dart';
import 'package:google_fonts/google_fonts.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final storage = LocalStorageService(prefs);

  // Pre-populate demo data if empty
  if (storage.getUsers().isEmpty) {
    // create a demo owner and client
    final owner = {
      'id': 'owner-1',
      'name': 'Owner Demo',
      'email': 'owner@demo.com',
      'password': 'owner123',
      'role': UserRole.owner.toString(),
    };
    final client = {
      'id': 'client-1',
      'name': 'Client Demo',
      'email': 'client@demo.com',
      'password': 'client123',
      'role': UserRole.client.toString(),
    };
    await storage.saveUsers([owner, client]);
  }

  if (storage.getVenues().isEmpty) {
    final v1 = {
      'id': 'venue-1',
      'ownerId': 'owner-1',
      'title': 'Sunset Hall',
      'description':
          'Beautiful hall with garden view, perfect for weddings and corporate events.',
      'location': 'Kathmandu',
      'pricePerHour': 2000,
      'capacity': 200,
      'images': [
        'https://images.unsplash.com/photo-1522120694327-0eab2aa4bb3c?q=80&w=1080&auto=format&fit=crop&ixlib=rb-4.0.3&s=abc',
      ],
    };
    final v2 = {
      'id': 'venue-2',
      'ownerId': 'owner-1',
      'title': 'Ocean View Terrace',
      'description':
          'Open-air terrace with sea breeze, great for intimate parties.',
      'location': 'Pokhara',
      'pricePerHour': 1500,
      'capacity': 80,
      'images': [
        'https://images.unsplash.com/photo-1505691723518-34d6a5f9a1a1?q=80&w=1080&auto=format&fit=crop&ixlib=rb-4.0.3&s=def',
      ],
    };
    await storage.saveVenues([v1, v2]);
  }

  final authService = AuthService(storage);
  final venueService = VenueService(storage);
  final bookingService = BookingService(storage);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider(authService)),
        ChangeNotifierProvider(create: (_) => VenueProvider(venueService)),
        ChangeNotifierProvider(create: (_) => BookingProvider(bookingService)),
      ],
      child: VenueApp(),
    ),
  );
}

class VenueApp extends StatelessWidget {
  const VenueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VenueHub',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => SplashScreenWrapper(),
        '/login': (_) => LoginScreen(),
        '/register': (_) => RegisterScreen(),
        '/home': (_) => HomeScreen(),
      },
    );
  }
}

class SplashScreenWrapper extends StatefulWidget {
  @override
  _SplashScreenWrapperState createState() => _SplashScreenWrapperState();
}

class _SplashScreenWrapperState extends State<SplashScreenWrapper> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 800), () {
      // Go to login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) => SplashScreen();
}
