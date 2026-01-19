import 'package:flutter/material.dart';
import '../data.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset('images/index-bg.jpg', fit: BoxFit.cover, width: double.infinity, height: double.infinity),
          Container(
            color: Colors.black.withOpacity(0.4),
            child: ListView(
              padding: EdgeInsets.all(24),
              children: [
                SizedBox(height: 60),
                Text('Diseases', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                SizedBox(height: 24),
                ...diseases.map((disease) => Card(
                  child: ListTile(
                    title: Text(disease['name']),
                    subtitle: Text(disease['description']),
                    onTap: () {
                      Navigator.pushNamed(context, '/disease', arguments: disease);
                    },
                  ),
                ))
              ],
            ),
          ),
        ],
      ),
    );
  }
}
