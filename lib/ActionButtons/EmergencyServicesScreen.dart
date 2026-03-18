import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyServicesScreen extends StatelessWidget {
  final List<Map<String, dynamic>> emergencyNumbers = [
    {'name': '🚓 Police', 'number': '122', 'icon': Icons.local_police, 'color': Colors.blue},
    {'name': '🚑 Ambulance', 'number': '123', 'icon': Icons.local_hospital, 'color': Colors.red},
    {'name': '🚒 Fire Department', 'number': '180', 'icon': Icons.fire_truck, 'color': Colors.orange},
  ];

  void _callNumber(String number) async {
    final Uri url = Uri.parse('tel:$number');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      print("Cannot make the call");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Emergency Services',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent, // اجعل الخلفية شفافة
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.purpleAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: emergencyNumbers.length,
              itemBuilder: (context, index) {
                final emergency = emergencyNumbers[index];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: ListTile(
                    leading: Icon(emergency['icon'], color: emergency['color'], size: 30),
                    title: Text(emergency['name'], style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    subtitle: Text('Number: ${emergency['number']}', style: TextStyle(fontSize: 16, color: Colors.black54)),
                    trailing: IconButton(
                      icon: Icon(Icons.call, color: Colors.green),
                      onPressed: () => _callNumber(emergency['number']),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () => _callNumber('112'), // General emergency number
            icon: Icon(Icons.warning, size: 28, color: Colors.white),
            label: Text('Call Emergency', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold ,  color: Colors.white,)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
