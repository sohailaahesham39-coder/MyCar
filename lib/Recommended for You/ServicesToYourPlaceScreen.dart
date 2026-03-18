import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../PaymentScreen.dart';
import 'AllCarServicesScreen.dart'; // استيراد شاشة الدفع

// تعريف فئة `ServiceLocation`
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

// شاشة عرض الخدمات
class ServicesToYourPlaceScreen extends StatelessWidget {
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
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Services To Your Place"),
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

// `ServiceCard` كود البطاقة الخاصة بكل خدمة


// `ServiceCard` كود البطاقة الخاصة بكل خدمة
class ServiceCard extends StatefulWidget {
  final ServiceLocation location;
  const ServiceCard({required this.location});

  @override
  _ServiceCardState createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  List<String> selectedServices = [];
  List<String> availableServices = [
    "Car Washing",
    "Battery Replacement",
    "Tire Repair",
    "Oil Change",
    "Fuel Delivery",
    "Simple Repairs",
  ];

  double price = 0;
  int time = 0;
  bool showDetails = false;
  String userAddress = ""; // عنوان المستخدم

  Map<String, IconData> serviceIcons = {
    "Car Washing": Icons.car_repair,
    "Battery Replacement": Icons.battery_charging_full,
    "Tire Repair": Icons.build,
    "Oil Change": Icons.local_gas_station,
    "Fuel Delivery": Icons.local_shipping,
    "Simple Repairs": Icons.miscellaneous_services,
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
            // معلومات الخدمة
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

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildIconText(Icons.star, widget.location.rating.toString(), Colors.amber),
                _buildIconText(Icons.attach_money, "\$${price.toStringAsFixed(2)}", Colors.green),
                _buildIconText(Icons.timer, "$time min", Colors.blue),
              ],
            ),
            SizedBox(height: 12),

            Text(widget.location.description, style: TextStyle(color: Colors.white70)),
            SizedBox(height: 12),

            // اختيار الخدمات الإضافية
            MultiSelectDropdown(
              items: availableServices,
              selectedValues: selectedServices,
              serviceIcons: serviceIcons,
              onChanged: (newValues) {
                setState(() {
                  selectedServices = newValues;
                  price = widget.location.price + selectedServices.length * 20;
                  time = widget.location.estimatedArrivalTime + selectedServices.length * 5;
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

            // إدخال عنوان المستخدم
            TextField(
              onChanged: (value) => setState(() => userAddress = value),
              decoration: InputDecoration(
                labelText: "Enter Your Address",
                labelStyle: TextStyle(color: Colors.white),
                filled: true,
                fillColor: Colors.white.withOpacity(0.1),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                prefixIcon: Icon(Icons.location_on, color: Colors.orangeAccent),
              ),
              style: TextStyle(color: Colors.white),
            ),
            SizedBox(height: 16),

            // زر الحجز
            Center(
              child: ElevatedButton(
                onPressed: () async {
                  if (userAddress.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter your address before booking!")));
                    return;
                  }
                  DateTime? selectedDateTime = await _selectDateTime(context);
                  if (selectedDateTime != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PaymentScreen(
                          serviceName: widget.location.name,
                          location: userAddress,
                          cost: price,
                        ),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text("Book Now", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconText(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, color: color),
        SizedBox(width: 4),
        Text(text, style: TextStyle(color: Colors.white)),
      ],
    );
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
    Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Could not launch $url")));
    }
  }
}

// اختيار التاريخ والوقت
Future<DateTime?> _selectDateTime(BuildContext context) async {
  DateTime? pickedDate = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime.now(),
    lastDate: DateTime(2100),
  );

  if (pickedDate != null) {
    TimeOfDay? pickedTime = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (pickedTime != null) {
      return DateTime(pickedDate.year, pickedDate.month, pickedDate.day, pickedTime.hour, pickedTime.minute);
    }
  }
  return null;
}
