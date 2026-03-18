import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Booking {
  final String serviceName;
  final String location;
  final DateTime dateTime;
  final double price;
  final bool isCompleted;
  final String? notes;
  final String? providerName;
  final String? imageUrl;

  const Booking({
    required this.serviceName,
    required this.location,
    required this.dateTime,
    required this.price,
    this.isCompleted = false,
    this.notes,
    this.providerName,
    this.imageUrl,
  });
}

class BookingScreen extends StatelessWidget {
  final List<Booking> upcomingBookings;
  final List<Booking> pastBookings;

  const BookingScreen({
    Key? key,
    required this.upcomingBookings,
    required this.pastBookings,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Bookings"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: upcomingBookings.isEmpty && pastBookings.isEmpty
          ? _buildEmptyState()
          : _buildBookingsList(context),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.calendar_today_outlined,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            "No bookings yet",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Your upcoming and past bookings will appear here",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[500],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildBookingsList(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (upcomingBookings.isNotEmpty) ...[
            _buildSectionHeader(context, "Upcoming Bookings", Icons.upcoming),
            const SizedBox(height: 12),
            ...upcomingBookings.map((booking) => _buildBookingCard(
              context,
              booking,
              isUpcoming: true,
            )),
          ],

          if (upcomingBookings.isNotEmpty && pastBookings.isNotEmpty)
            const SizedBox(height: 24),

          if (pastBookings.isNotEmpty) ...[
            _buildSectionHeader(context, "Past Bookings", Icons.history),
            const SizedBox(height: 12),
            ...pastBookings.map((booking) => _buildBookingCard(
              context,
              booking,
              isUpcoming: false,
            )),
          ],
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          size: 22,
          color: Theme.of(context).primaryColor,
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).primaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildBookingCard(BuildContext context, Booking booking, {required bool isUpcoming}) {
    // Format date and time
    final dateFormat = DateFormat('E, MMM d, yyyy');
    final timeFormat = DateFormat('h:mm a');
    final formattedDate = dateFormat.format(booking.dateTime);
    final formattedTime = timeFormat.format(booking.dateTime);

    // Calculate days remaining for upcoming bookings
    final daysRemaining = isUpcoming
        ? booking.dateTime.difference(DateTime.now()).inDays
        : null;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
        border: isUpcoming
            ? Border.all(color: Theme.of(context).primaryColor.withOpacity(0.3), width: 1.5)
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status bar at top
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            decoration: BoxDecoration(
              color: isUpcoming
                  ? Theme.of(context).primaryColor
                  : Colors.grey[400],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isUpcoming ? "Upcoming" : "Completed",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (isUpcoming && daysRemaining != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      daysRemaining == 0
                          ? "Today"
                          : daysRemaining == 1
                          ? "Tomorrow"
                          : "In $daysRemaining days",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Main content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Service name
                Text(
                  booking.serviceName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                // Service details
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left column - icon placeholders
                    Column(
                      children: [
                        _buildInfoIcon(Icons.location_on, Colors.redAccent),
                        const SizedBox(height: 16),
                        _buildInfoIcon(Icons.calendar_today, Colors.blue),
                        const SizedBox(height: 16),
                        _buildInfoIcon(Icons.access_time, Colors.orange),
                        if (booking.providerName != null) ...[
                          const SizedBox(height: 16),
                          _buildInfoIcon(Icons.person, Colors.purple),
                        ],
                      ],
                    ),

                    const SizedBox(width: 12),

                    // Right column - details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            booking.location,
                            style: const TextStyle(fontSize: 15),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            formattedDate,
                            style: const TextStyle(fontSize: 15),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            formattedTime,
                            style: const TextStyle(fontSize: 15),
                          ),
                          if (booking.providerName != null) ...[
                            const SizedBox(height: 16),
                            Text(
                              booking.providerName!,
                              style: const TextStyle(fontSize: 15),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),

                // Notes section if available
                if (booking.notes != null) ...[
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.notes, size: 20, color: Colors.grey[600]),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          booking.notes!,
                          style: TextStyle(
                            fontSize: 14,
                            fontStyle: FontStyle.italic,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],

                const SizedBox(height: 16),
                const Divider(),

                // Price and action buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Price
                    Text(
                      "\$${booking.price.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isUpcoming ? Colors.green[700] : Colors.grey[700],
                      ),
                    ),

                    // Action buttons
                    Row(
                      children: [
                        if (isUpcoming) ...[
                          _buildActionButton(
                            context,
                            "Reschedule",
                            Icons.schedule,
                            Colors.orange,
                            onPressed: () {
                              // Reschedule logic
                            },
                          ),
                          const SizedBox(width: 8),
                          _buildActionButton(
                            context,
                            "Cancel",
                            Icons.close,
                            Colors.red,
                            onPressed: () {
                              // Cancel logic
                            },
                          ),
                        ] else ...[
                          _buildActionButton(
                            context,
                            "Book Again",
                            Icons.repeat,
                            Theme.of(context).primaryColor,
                            onPressed: () {
                              // Rebook logic
                            },
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoIcon(IconData icon, Color color) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        icon,
        color: color,
        size: 18,
      ),
    );
  }

  Widget _buildActionButton(
      BuildContext context,
      String label,
      IconData icon,
      Color color, {
        required VoidCallback onPressed,
      }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 16),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }
}

// Example usage:
class BookingScreenExample extends StatelessWidget {
  const BookingScreenExample({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Sample data
    final upcomingBookings = [
      Booking(
          serviceName: "Swedish Massage",
          location: "Wellness Spa Center, 123 Main St",
          dateTime: DateTime.now().add(const Duration(days: 2)),
          price: 85.00,
          providerName: "Dr. Sarah Johnson",
          notes: "Please arrive 15 minutes early for check-in."
      ),
      Booking(
        serviceName: "Dental Check-up",
        location: "City Dental Clinic, 456 Park Ave",
        dateTime: DateTime.now().add(const Duration(days: 7)),
        price: 120.00,
        providerName: "Dr. Michael Chen",
      ),
    ];

    final pastBookings = [
      Booking(
        serviceName: "Haircut & Style",
        location: "Beauty Salon, 789 Broadway",
        dateTime: DateTime.now().subtract(const Duration(days: 10)),
        price: 65.00,
        isCompleted: true,
        providerName: "Lisa Anderson",
      ),
      Booking(
        serviceName: "Car Maintenance",
        location: "Auto Repair Shop, 321 Industrial Blvd",
        dateTime: DateTime.now().subtract(const Duration(days: 30)),
        price: 250.00,
        isCompleted: true,
        notes: "Changed oil, rotated tires, and replaced air filter.",
      ),
    ];

    return BookingScreen(
      upcomingBookings: upcomingBookings,
      pastBookings: pastBookings,
    );
  }
}