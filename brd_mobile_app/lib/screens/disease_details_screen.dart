import 'package:flutter/material.dart';

class DiseaseDetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final disease = ModalRoute.of(context)!.settings.arguments as Map;
    return Scaffold(
      appBar: AppBar(title: Text(disease['name'])),
      body: ListView(
        padding: EdgeInsets.all(24),
        children: [
          Text(disease['description'], style: TextStyle(fontSize: 18)),
          SizedBox(height: 24),
          Text('Hospitals', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ...disease['hospitals'].map<Widget>((hospital) => Card(
            child: ListTile(
              title: Text(hospital['name']),
              subtitle: Text(hospital['address']),
              trailing: Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.pushNamed(context, '/booking', arguments: {
                  'disease': disease['name'],
                  'hospital': hospital
                });
              },
            ),
          ))
        ],
      ),
    );
  }
}
