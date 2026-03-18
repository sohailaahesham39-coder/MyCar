import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'ServiceLocation.dart';


class ServiceLocationData {
  // Car Wash Locations
  static List<ServiceLocation> getCarWashLocations() {
    return [
      ServiceLocation(
        name: "Premium Auto Spa",
        description: "Luxury car wash with premium detailing services",
        rating: 4.8,
        address: "123 Main Street, Downtown",
        latitude: 25.2048,
        longitude: 55.2708,
        isOpen: true,
        phoneNumber: "+1-555-0123",
        price: 49.99,
        estimatedArrivalTime: 15,
        vehicleTypes: ["Sedan", "SUV", "Truck"],
        has24HourService: false,
      ),
      ServiceLocation(
        name: "Express Car Wash",
        description: "Quick and affordable car wash services",
        rating: 4.5,
        address: "456 Side Road",
        latitude: 25.2150,
        longitude: 55.2800,
        isOpen: false,
        phoneNumber: "+1-555-0456",
        price: 29.99,
        estimatedArrivalTime: 10,
        vehicleTypes: ["Compact", "Sedan", "SUV"],
        has24HourService: false,
      ),
    ];
  }

  // Winch Services
  static List<ServiceLocation> getWinchLocations() {
    return [
      ServiceLocation(
        name: "Fast Tow Services",
        description: "Reliable 24/7 towing and roadside assistance",
        rating: 4.7,
        address: "789 Highway Road",
        latitude: 25.2201,
        longitude: 55.2905,
        isOpen: true,
        phoneNumber: "+1-555-0789",
        price: 99.99,
        estimatedArrivalTime: 20,
        vehicleTypes: ["All Vehicles"],
        has24HourService: true,
      ),
      ServiceLocation(
        name: "Emergency Winch",
        description: "Quick-response winch and towing services",
        rating: 4.6,
        address: "555 Rescue Lane",
        latitude: 25.2305,
        longitude: 55.3000,
        isOpen: true,
        phoneNumber: "+1-555-0555",
        price: 85.00,
        estimatedArrivalTime: 25,
        vehicleTypes: ["Sedan", "SUV", "Truck"],
        has24HourService: true,
      ),
    ];
  }

  // Gas Stations
  static List<ServiceLocation> getGasStations() {
    return [
      ServiceLocation(
        name: "Shell Premium Station",
        description: "Full-service gas station with convenience store",
        rating: 4.6,
        address: "789 Fuel Avenue",
        latitude: 25.2285,
        longitude: 55.2867,
        isOpen: true,
        phoneNumber: "+1-555-0125",
        price: 0.0,
        estimatedArrivalTime: 5,
        vehicleTypes: ["All Vehicles"],
        has24HourService: true,
      ),
      ServiceLocation(
        name: "BP Fuel Stop",
        description: "Self-service gas station with 24/7 access",
        rating: 4.4,
        address: "102 Gasoline Street",
        latitude: 25.2500,
        longitude: 55.3100,
        isOpen: true,
        phoneNumber: "+1-555-0102",
        price: 0.0,
        estimatedArrivalTime: 7,
        vehicleTypes: ["All Vehicles"],
        has24HourService: true,
      ),
    ];
  }

  // Garage Services
  static List<ServiceLocation> getGarageLocations() {
    return [
      ServiceLocation(
        name: "AutoTech Garage",
        description: "Full-service automotive repair center",
        rating: 4.7,
        address: "321 Mechanic Street",
        latitude: 25.2048,
        longitude: 55.2708,
        isOpen: true,
        phoneNumber: "+1-555-0126",
        price: 0.0,
        estimatedArrivalTime: 30,
        vehicleTypes: ["Sedan", "SUV", "Truck"],
        has24HourService: false,
      ),
      ServiceLocation(
        name: "QuickFix Auto",
        description: "Affordable and fast car repairs",
        rating: 4.5,
        address: "432 Repair Avenue",
        latitude: 25.2600,
        longitude: 55.3200,
        isOpen: false,
        phoneNumber: "+1-555-0432",
        price: 0.0,
        estimatedArrivalTime: 25,
        vehicleTypes: ["Compact", "Sedan", "SUV"],
        has24HourService: false,
      ),
    ];
  }
}




class ServiceDetailScreen extends StatelessWidget {
  final String serviceName;
  final String imageUrl;
  final String description;
  final double rating;
  final String location;
  final double cost;
  final List<String> comments;

  const ServiceDetailScreen({
    Key? key,
    required this.serviceName,
    required this.imageUrl,
    required this.description,
    required this.rating,
    required this.location,
    required this.cost,
    required this.comments,
  }) : super(key: key);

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
              child: Image.network(imageUrl, height: 200, width: double.infinity, fit: BoxFit.cover),
            ),
            const SizedBox(height: 10),
            Text(
              serviceName,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(description, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber),
                Text("$rating", style: TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 10),
            Text("Location: $location", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            const SizedBox(height: 10),
            Text("Cost: \$${cost.toStringAsFixed(2)}", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            const SizedBox(height: 10),
            const Text("Comments:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Expanded(
              child: ListView.builder(
                itemCount: comments.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(Icons.comment, color: Colors.blueGrey),
                    title: Text(comments[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

