import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:url_launcher/url_launcher.dart';

import 'ServiceDetailScreen.dart';
import 'ServiceLocation.dart';
import 'ServiceLocationCard.dart';

class ServiceLocationsScreen extends StatefulWidget {
  final String serviceType;

  const ServiceLocationsScreen({
    Key? key,
    required this.serviceType,
  }) : super(key: key);

  @override
  _ServiceLocationsScreenState createState() => _ServiceLocationsScreenState();
}

class _ServiceLocationsScreenState extends State<ServiceLocationsScreen> {
  List<ServiceLocation> locations = [];

  @override
  void initState() {
    super.initState();
    _loadLocations();
  }

  void _loadLocations() {
    switch (widget.serviceType) {
      case 'Car Wash':
        locations = ServiceLocationData.getCarWashLocations();
        break;
      case 'Winch Services':
        locations = ServiceLocationData.getWinchLocations();
        break;
      case 'Gas Filling':
        locations = ServiceLocationData.getGasStations();
        break;
      case 'Garage Services':
        locations = ServiceLocationData.getGarageLocations();
        break;
      default:
        locations = [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF24114B),
      body: Stack(
        children: [
          _buildMap(),
          _buildHeader(),
          _buildLocationsList(),
        ],
      ),
    );
  }

  Widget _buildMap() {
    return FlutterMap(
      options: MapOptions(
        center: locations.isNotEmpty
            ? LatLng(locations.first.latitude, locations.first.longitude)
            : const LatLng(25.2048, 55.2708),
        zoom: 13.0,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
          subdomains: ['a', 'b', 'c'],
        ),
        MarkerLayer(
          markers: locations.map((location) {
            return Marker(
              width: 40,
              height: 40,
              point: LatLng(location.latitude, location.longitude),
              child: const Icon(
                Icons.location_on,
                color: Colors.red,
                size: 40,
              ),
            );
          }).toList(),
        ),


      ],
    );
  }

  Widget _buildHeader() {
    return Positioned(
      top: 40,
      left: 16,
      right: 16,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF522999),
          borderRadius: BorderRadius.circular(15),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.serviceType,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${locations.length} locations found',
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.filter_list, color: Colors.white),
              onPressed: () {
                // Implement filtering
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationsList() {
    return DraggableScrollableSheet(
      initialChildSize: 0.3,
      minChildSize: 0.1,
      maxChildSize: 0.7,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFF24114B),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 5,
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white38,
                  borderRadius: BorderRadius.circular(2.5),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: locations.length,
                  itemBuilder: (context, index) {
                    return ServiceLocationCard(location: locations[index]);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// Function to make a phone call
Future<void> _makePhoneCall(String phoneNumber) async {
  final Uri phoneUri = Uri.parse("tel:$phoneNumber");
  if (await canLaunchUrl(phoneUri)) {
    await launchUrl(phoneUri);
  }
}

// Function to open Google Maps
Future<void> _openGoogleMaps(double lat, double lng) async {
  final Uri mapsUri =
  Uri.parse("https://www.google.com/maps/search/?api=1&query=$lat,$lng");
  if (await canLaunchUrl(mapsUri)) {
    await launchUrl(mapsUri);
  }
}
