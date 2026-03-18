import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../PaymentScreen.dart';

class ElectricalServiceScreen extends StatelessWidget {
  final List<ServiceLocation> locations = [
    ServiceLocation(
      name: "PowerFix Electricals",
      address: "12 Main St",
      description: "Professional home and industrial electrical services",
      rating: 4.8,
      price: 150.00,
      estimatedArrivalTime: 30,
      isOpen: true,
      vehicleTypes: ["Home Wiring", "Industrial Repairs"],
        has24HourService: true
    ),
    ServiceLocation(
      name: "Bright Spark Services",
      address: "456 Electric Ave",
      description: "Affordable electrical maintenance and emergency repairs",
      rating: 4.6,
      price: 100.00,
      estimatedArrivalTime: 20,
      isOpen: false,
      vehicleTypes: ["Lighting Fix", "Emergency Support"],
        has24HourService: true
    ),
    ServiceLocation(
      name: "QuickVolt Solutions",
      address: "789 Power Road",
      description: "Fast and reliable electrical troubleshooting services",
      rating: 4.9,
      price: 120.50,
      estimatedArrivalTime: 25,
      isOpen: true,
      vehicleTypes: ["Circuit Repairs", "Voltage Testing"],
        has24HourService: true
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Electrical Services"),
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
  String? selectedInspection;
  List<String> ElectricalService = ["Circuit Repairs", "Lighting Fix", "Emergency Support"];
  double price = 0;
  int time = 0;
  bool showDetails = false;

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
            Container(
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
                  value: selectedInspection,
                  dropdownColor: Color(0xFF311B92), // Dark purple dropdown background
                  hint: Text(
                    "Select Inspection Type",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold), // White hint text
                  ),
                  items: ElectricalService.map((String inspection) {
                    return DropdownMenuItem<String>(
                      value: inspection,
                      child: Row(
                        children: [
                          Icon(
                            _getIconForInspection(inspection),
                            color: Colors.amberAccent, // Bright contrast icon color
                          ),
                          SizedBox(width: 8),
                          Text(
                            inspection,
                            style: TextStyle(color: Colors.white), // White text for dropdown items
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedInspection = value;
                      price += 20;
                      time += 5;
                    });
                  },
                  icon: Icon(Icons.arrow_drop_down, color: Colors.white), // White dropdown arrow
                  isExpanded: true,
                ),
              ),
            ),


            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(Icons.phone, "Call", () => launchUrl(Uri.parse("tel:123456789"))),
                _buildActionButton(Icons.directions, "Directions", () => launchUrl(Uri.parse("https://maps.google.com"))),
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
                    // Navigate to BookingScreen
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

                    // Simulate payment confirmation (You can replace this with real payment logic)
                    bool paymentConfirmed = true;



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
    return ElevatedButton.icon(icon: Icon(icon, color: Colors.white), label: Text(label, style: TextStyle(color: Colors.white)), onPressed: onTap, style: ElevatedButton.styleFrom(backgroundColor: Colors.black45, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8)));
  }
}

IconData _getIconForInspection(String inspection) {
  switch (inspection) {
    case "Basic Check":
      return Icons.check_circle_outline;
    case "Advanced Scan":
      return Icons.scanner;
    case "Full Diagnostic":
      return Icons.build;
    default:
      return Icons.help_outline;
  }
}



class ServiceLocation {
  final String name, address, description;
  final double rating, price;
  final int estimatedArrivalTime;
  final bool isOpen, has24HourService;
  final List<String> vehicleTypes;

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