import 'package:flutter/material.dart';

class ServiceDetail extends StatelessWidget {
  final String serviceName;
  final String imageUrl;
  final String description;
  final double rating;
  final String location;
  final List<String> comments;
  final double cost;

  ServiceDetail({
    required this.serviceName,
    required this.imageUrl,
    required this.description,
    required this.rating,
    required this.location,
    required this.comments,
    required this.cost,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(serviceName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                imageUrl,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 10),
            Text(
              serviceName,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(description),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber),
                SizedBox(width: 5),
                Text("Rating: $rating"),
              ],
            ),
            SizedBox(height: 10),
            Text("Location: $location", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("Cost: \$$cost", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
          ],
        ),
      ),
    );
  }
}

