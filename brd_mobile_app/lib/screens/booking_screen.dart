import 'package:flutter/material.dart';
import '../data.dart';
import 'package:uuid/uuid.dart';

class BookingScreen extends StatefulWidget {
  @override
  _BookingScreenState createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _formKey = GlobalKey<FormState>();
  String patientName = '';
  String date = '';
  String time = '';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    final disease = args['disease'];
    final hospital = args['hospital'];
    return Scaffold(
      body: Stack(
        children: [
          Image.asset('images/booking-bg.jpg', fit: BoxFit.cover, width: double.infinity, height: double.infinity),
          Container(
            color: Colors.black.withOpacity(0.5),
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24),
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Book Appointment', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                          SizedBox(height: 16),
                          Text('Disease: $disease'),
                          Text('Hospital: ${hospital['name']}'),
                          SizedBox(height: 16),
                          TextFormField(
                            decoration: InputDecoration(labelText: 'Patient Name'),
                            onChanged: (val) => patientName = val,
                            validator: (val) => val!.isEmpty ? 'Enter name' : null,
                          ),
                          TextFormField(
                            decoration: InputDecoration(labelText: 'Date (YYYY-MM-DD)'),
                            onChanged: (val) => date = val,
                            validator: (val) => val!.isEmpty ? 'Enter date' : null,
                          ),
                          TextFormField(
                            decoration: InputDecoration(labelText: 'Time (e.g. 10:30 AM)'),
                            onChanged: (val) => time = val,
                            validator: (val) => val!.isEmpty ? 'Enter time' : null,
                          ),
                          SizedBox(height: 16),
                          ElevatedButton(
                            child: Text('Book'),
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                final appointmentNumber = Uuid().v4().substring(0, 8).toUpperCase();
                                bookings.add({
                                  'appointmentNumber': appointmentNumber,
                                  'disease': disease,
                                  'hospital': hospital['name'],
                                  'date': date,
                                  'time': time,
                                  'patientName': patientName,
                                  'status': 'Confirmed'
                                });
                                Navigator.pushNamed(context, '/tracking', arguments: appointmentNumber);
                              }
                            },
                          )
                        ],
                      ),
                    ),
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
