import 'package:flutter/material.dart';
import '../data.dart';

class TrackingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final appointmentNumber = ModalRoute.of(context)!.settings.arguments as String?;
    final booking = bookings.firstWhere((b) => b['appointmentNumber'] == appointmentNumber, orElse: () => null);
    return Scaffold(
      body: Stack(
        children: [
          Image.asset('images/track-bg.jpg', fit: BoxFit.cover, width: double.infinity, height: double.infinity),
          Container(
            color: Colors.black.withOpacity(0.5),
            child: Center(
              child: booking == null
                  ? Text('No appointment found', style: TextStyle(color: Colors.white, fontSize: 24))
                  : Card(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Appointment Details', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                            SizedBox(height: 16),
                            Text('Appointment #: ${booking['appointmentNumber']}'),
                            Text('Disease: ${booking['disease']}'),
                            Text('Hospital: ${booking['hospital']}'),
                            Text('Date: ${booking['date']}'),
                            Text('Time: ${booking['time']}'),
                            Text('Patient: ${booking['patientName']}'),
                            Text('Status: ${booking['status']}'),
                          ],
                        ),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
