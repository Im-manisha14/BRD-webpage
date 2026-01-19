import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/disease_details_screen.dart';
import 'screens/booking_screen.dart';
import 'screens/tracking_screen.dart';

void main() {
  runApp(BRDApp());
}

class BRDApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BRD Healthcare',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(),
        '/disease': (context) => DiseaseDetailsScreen(),
        '/booking': (context) => BookingScreen(),
        '/tracking': (context) => TrackingScreen(),
      },
    );
  }
}
