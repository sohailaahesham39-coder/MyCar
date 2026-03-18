import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../PaymentScreen.dart';  // Import PaymentScreen

// Assuming this is your ServiceLocation class
class ServiceLocation {
  final String name;
  final String address;
  final String description;
  final double rating;
  final double price;
  final int estimatedArrivalTime;
  final bool isOpen;
  final List<String> vehicleTypes;
  final bool has24HourService;

  ServiceLocation({
    required this.name,
    required this.address,
    required this.description,
    required this.rating,
    required this.price,
    required this.estimatedArrivalTime,
    required this.isOpen,
    required this.vehicleTypes,
    required this.has24HourService,
  });
}

class AllCarServicesScreen extends StatelessWidget {
  final List<ServiceLocation> locations = [
    ServiceLocation(
      name: "Rapid Tow Solutions",
      address: "789 Highway Road",
      description: "Reliable 24/7 towing and roadside assistance",
      rating: 4.7,
      price: 99.99,
      estimatedArrivalTime: 20,
      isOpen: true,
      vehicleTypes: ["All Vehicles"],
      has24HourService: true,
    ),
    ServiceLocation(
      name: "Precision Auto Diagnostics",
      address: "123 Main St",
      description: "Comprehensive vehicle diagnostics and safety checks",
      rating: 4.9,
      price: 120.50,
      estimatedArrivalTime: 25,
      isOpen: false,
      vehicleTypes: ["SUV", "Sedan"],
      has24HourService: false,
    ),
    ServiceLocation(
      name: "Swift Auto Check",
      address: "456 Elm Ave",
      description: "Affordable and fast vehicle scanning services",
      rating: 4.5,
      price: 80.00,
      estimatedArrivalTime: 15,
      isOpen: true,
      vehicleTypes: ["Trucks", "Motorcycles"],
      has24HourService: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Car Services"),
        backgroundColor: Color(0xFF522999),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: locations.length,
        itemBuilder: (context, index) {
          return ServiceCard(location: locations[index]);
        },
      ),
    );
  }
}

class ServiceCard extends StatefulWidget {
  final ServiceLocation location;
  const ServiceCard({required this.location});

  @override
  _ServiceCardState createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  List<String> selectedInspections = [];
  List<String> allCarServices = [
    "Glass Repair",
    "Car Battery Replacement",
    "Car Detailing",
    "Air Conditioning (A/C) Service",
    "Fuel System",
    "Brake Services",
  ];

  double price = 0;
  int time = 0;
  bool showDetails = false;

  Map<String, IconData> serviceIcons = {
    "Glass Repair": Icons.remove_red_eye,
    "Car Battery Replacement": Icons.battery_charging_full,
    "Car Detailing": Icons.cleaning_services,
    "Air Conditioning (A/C) Service": Icons.ac_unit,
    "Fuel System": Icons.local_gas_station,
    "Brake Services": Icons.access_alarm,
  };

  @override
  void initState() {
    super.initState();
    price = widget.location.price;
    time = widget.location.estimatedArrivalTime;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFF673AB7),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.location.name, style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 4),
                    Text(widget.location.address, style: TextStyle(color: Colors.white70)),
                  ],
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: widget.location.isOpen ? Colors.green : Colors.red, borderRadius: BorderRadius.circular(12)),
                  child: Text(widget.location.isOpen ? 'OPEN' : 'CLOSED', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            SizedBox(height: 12),
            Text(widget.location.description, style: TextStyle(color: Colors.white70)),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildIconText(Icons.star, widget.location.rating.toString(), Colors.amber),
                _buildIconText(Icons.attach_money, "\$${price.toStringAsFixed(2)}", Colors.green),
                _buildIconText(Icons.timer, "$time min", Colors.blue),
              ],
            ),
            SizedBox(height: 12),
            MultiSelectDropdown<String>(
              items: allCarServices,
              selectedValues: selectedInspections,
              serviceIcons: serviceIcons,
              onChanged: (newValues) {
                setState(() {
                  selectedInspections = newValues;
                  price = widget.location.price + selectedInspections.length * 20;
                  time = widget.location.estimatedArrivalTime + selectedInspections.length * 5;
                });
              },
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(Icons.phone, "Call", () => _launchUrl("tel:123456789")),
                _buildActionButton(Icons.directions, "Directions", () => _launchUrl("https://maps.google.com")),
                _buildActionButton(Icons.info_outline, "Details", () => setState(() => showDetails = !showDetails)),
              ],
            ),
            if (showDetails) ...[
              SizedBox(height: 12),
              Text("More details about the service...", style: TextStyle(color: Colors.white70)),
            ],
            SizedBox(height: 16),
            Center(
              child: ElevatedButton(
                onPressed: () async {
                  DateTime? selectedDateTime = await _selectDateTime(context);

                  if (selectedDateTime != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PaymentScreen(
                          serviceName: widget.location.name,
                          location: widget.location.address,
                          cost: price,
                        ),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                ),
                child: const Text(
                  "Book Now",
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconText(IconData icon, String text, Color color) {
    return Row(children: [Icon(icon, color: color, size: 20), SizedBox(width: 4), Text(text, style: TextStyle(color: Colors.white))]);
  }

  Widget _buildActionButton(IconData icon, String label, VoidCallback onTap) {
    return ElevatedButton.icon(
      icon: Icon(icon, color: Colors.white),
      label: Text(label, style: TextStyle(color: Colors.white)),
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black45,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}

// The MultiSelectDropdown widget
class MultiSelectDropdown<T> extends StatelessWidget {
  final List<String> items;
  final List<String> selectedValues;
  final ValueChanged<List<String>> onChanged;
  final Map<String, IconData> serviceIcons;

  MultiSelectDropdown({
    required this.items,
    required this.selectedValues,
    required this.onChanged,
    required this.serviceIcons,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF673AB7), Color(0xFF512DA8), Color(0xFF311B92)], // Different purple shades
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.deepPurpleAccent, width: 1.5),
      ),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: null,
          dropdownColor: Color(0xFF311B92), // Dark purple dropdown background
          hint: Text(
            "Select Services",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold), // White hint text
          ),
          isExpanded: true,
          icon: Icon(Icons.arrow_drop_down, color: Colors.white), // White dropdown arrow
          items: items.map((String item) {
            bool isSelected = selectedValues.contains(item); // Check if the item is selected
            return DropdownMenuItem<String>(
              value: item,
              child: Container(
                color: isSelected ? Colors.white60 : Colors.transparent, // Change background for selected
                child: Row(
                  children: [
                    Icon(
                      serviceIcons[item] ?? Icons.help_outline, // Default icon if no custom icon found
                      color: isSelected ? Colors.white : Colors.orange.shade300, // Change icon color based on selection
                    ),
                    SizedBox(width: 8),
                    Text(
                      item,
                      style: TextStyle(color: isSelected ? Colors.white : Colors.white70), // Change text color
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
          onChanged: (String? value) {
            if (value != null) {
              List<String> newValues = List.from(selectedValues);
              if (selectedValues.contains(value)) {
                newValues.remove(value); // Deselect if it's already selected
              } else {
                newValues.add(value); // Select the new value
              }
              onChanged(newValues);
            }
          },
        ),
      ),
    );
  }
}


// Function to select date and time
Future<DateTime?> _selectDateTime(BuildContext context) async {
  DateTime? pickedDate = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime.now(),
    lastDate: DateTime(2100),
  );

  if (pickedDate != null) {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null) {
      return DateTime(pickedDate.year, pickedDate.month, pickedDate.day, pickedTime.hour, pickedTime.minute);
    }
  }
  return null;
}
