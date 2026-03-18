import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/BookingScreen.dart';
import '../PaymentScreen.dart';
import '../Featured Services/ServiceLocation.dart' as widget;
import '../widgets/NotificationsScreen.dart';
import 'ServiceLocation.dart';


class ServiceLocationCard extends StatelessWidget {
  final ServiceLocation location;

  const ServiceLocationCard({
    Key? key,
    required this.location,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: const Color(0xFF522999),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Location Name & Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        location.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        location.address,
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: location.isOpen ? Colors.green : Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    location.isOpen ? 'OPEN' : 'CLOSED',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Description
            Text(
              location.description,
              style: const TextStyle(color: Colors.white70),
            ),

            const SizedBox(height: 12),

            // Rating, Price & Estimated Arrival Time
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildIconText(Icons.star, location.rating.toString(), Colors.amber),
                _buildIconText(Icons.attach_money, "\$${location.price.toStringAsFixed(2)}", Colors.green),
                _buildIconText(Icons.timer, "${location.estimatedArrivalTime} min", Colors.blue),
              ],
            ),

            const SizedBox(height: 12),

            // Vehicle Types Supported
            Wrap(
              spacing: 8,
              children: location.vehicleTypes
                  .map((type) => Chip(
                label: Text(type, style: const TextStyle(color: Colors.white)),
                backgroundColor: Colors.black38,
              ))
                  .toList(),
            ),

            const SizedBox(height: 12),

            // 24-Hour Service
            if (location.has24HourService)
              Row(
                children: const [
                  Icon(Icons.access_time, color: Colors.orange, size: 20),
                  SizedBox(width: 4),
                  Text("24/7 Service Available", style: TextStyle(color: Colors.white)),
                ],
              ),

            const SizedBox(height: 16),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(
                  icon: Icons.phone,
                  label: 'Call',
                  onPressed: () => _makePhoneCall(location.phoneNumber),
                ),
                _buildActionButton(
                  icon: Icons.directions,
                  label: 'Directions',
                  onPressed: () => _openGoogleMaps(location.latitude, location.longitude),
                ),
                _buildActionButton(
                  icon: Icons.info_outline,
                  label: 'Details',
                  onPressed: () {
                    // Implement details navigation logic
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Centered "Book Now" Button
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
                          cost: 67,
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

  Widget _buildIconText(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(color: Colors.white)),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      icon: Icon(icon, color: Colors.white),
      label: Text(label, style: const TextStyle(color: Colors.white)),
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black45,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }

  // Function to make a phone call
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: "tel", path: phoneNumber);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      debugPrint("Could not launch $phoneUri");
    }
  }

  // Function to open Google Maps
  Future<void> _openGoogleMaps(double lat, double lng) async {
    final Uri mapsUri = Uri.parse("https://www.google.com/maps/search/?api=1&query=$lat,$lng");
    if (await canLaunchUrl(mapsUri)) {
      await launchUrl(mapsUri);
    } else {
      debugPrint("Could not launch $mapsUri");
    }
  }
}
