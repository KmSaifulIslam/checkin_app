import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/active_point_provider.dart';
import 'providers/checkin_provider.dart';
import 'providers/live_count_provider.dart';
import 'services/auth_service.dart';
import 'repositories/checkin_repository.dart';
import 'repositories/location_repository.dart';
import 'services/firebase_service.dart';

import 'screens/login_page.dart';
import 'screens/registration_page.dart';
import 'screens/map_page.dart';
import 'screens/checkin_status_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  final firebaseService = FirebaseService();
  final checkInRepository = CheckInRepository(firebaseService);
  final locationRepository = LocationRepository();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ActivePointProvider(checkInRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => CheckInProvider(checkInRepository, locationRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => LiveCountProvider(checkInRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => AuthService(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Check-In App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.light,
      ),
      initialRoute: '/login', // Default route
      routes: {
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegistrationPage(),
        '/map': (context) => const MapPage(),
        '/checkin_status': (context) => const CheckInStatusPage(),
      },
    );
  }
}
