import 'package:flutter/material.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'BookingScreen.dart';
import 'DashboardScreen.dart';
import 'NotificationsScreen.dart';
import 'ProfileScreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  // User data is now handled directly in ProfileScreen

  // Sample data for bookings
  late List<Booking> _upcomingBookings;
  late List<Booking> _pastBookings;

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _initializeBookings();
  }

  void _initializeBookings() {
    // Initialize with sample booking data
    // In a real app, you would fetch this from an API or database
    _upcomingBookings = [
      Booking(
          serviceName: "Therapy Session",
          location: "Wellness Center, 123 Main St",
          dateTime: DateTime.now().add(const Duration(days: 3)),
          price: 95.00,
          providerName: "Dr. Emma Wilson",
          notes: "Please bring your health insurance card."
      ),
      Booking(
        serviceName: "Dental Check-up",
        location: "City Dental Clinic, 456 Park Ave",
        dateTime: DateTime.now().add(const Duration(days: 10)),
        price: 120.00,
        providerName: "Dr. Michael Chen",
      ),
    ];

    _pastBookings = [
      Booking(
        serviceName: "Haircut & Style",
        location: "Beauty Salon, 789 Broadway",
        dateTime: DateTime.now().subtract(const Duration(days: 15)),
        price: 65.00,
        isCompleted: true,
        providerName: "Lisa Anderson",
      ),
      Booking(
        serviceName: "Car Maintenance",
        location: "Auto Repair Shop, 321 Industrial Blvd",
        dateTime: DateTime.now().subtract(const Duration(days: 45)),
        price: 250.00,
        isCompleted: true,
        notes: "Changed oil, rotated tires, and replaced air filter.",
      ),
    ];
  }

  Future<void> _loadUserData() async {
    // User data is now loaded directly in ProfileScreen
    // We keep this method for potential future shared data needs
    await SharedPreferences.getInstance();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = [
       DashboardScreen(),
      NotificationsScreen(
        bookingMessage: "Your appointment has been confirmed!",
        paymentMessage: "Payment processed successfully.",
        notificationDate: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      BookingScreen(
        upcomingBookings: _upcomingBookings,
        pastBookings: _pastBookings,
      ),
      ProfileScreen(),
    ];

    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: CurvedNavigationBar(
        index: _currentIndex,
        backgroundColor: Colors.white,
        color: const Color(0xFF522999),
        buttonBackgroundColor: const Color(0xFFAF88B2),
        height: 60,
        animationDuration: const Duration(milliseconds: 300),
        items: const [
          CurvedNavigationBarItem(
            child: Icon(Icons.home, color: Colors.white),
            label: 'Home',
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.notifications, color: Colors.white),
            label: 'Notifications',
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.book_online, color: Colors.white),
            label: 'Bookings',
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.person, color: Colors.white),
            label: 'Profile',
          ),
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}