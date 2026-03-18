import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:geolocator/geolocator.dart';
import '../ActionButtons/AIChatScreen.dart';
import '../ActionButtons/EmergencyServicesScreen.dart';
import '../Featured Services/ElectricalServiceScreen.dart';
import '../Featured Services/FullInspectionScreen.dart';
import '../Featured Services/TireChangeScreen.dart';
import '../Quick_Services/ServiceLocationsScreen.dart';
import '../Recommended for You/AllCarServicesScreen.dart';
import '../Recommended for You/ServicesToYourPlaceScreen.dart';



class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String _currentLocation = "Fetching location...";
  bool _isLiveLocationEnabled = true;
  bool _showAll = false;
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _allServices = [
    {'icon': Icons.support, 'label': 'Winch Services'},
    {'icon': Icons.local_car_wash, 'label': 'Car Wash'},
    {'icon': Icons.ev_station, 'label': 'Gas Filling'},
    {'icon': Icons.car_repair, 'label': 'Emergency Maintenance'},
    {'icon': Icons.medical_services, 'label': 'Ambulance'},
    {'icon': Icons.directions_car, 'label': 'Car Rental'},
    {'icon': Icons.garage, 'label': 'Garage Services'},
    {'icon': Icons.tune, 'label': 'Tuning'},
  ];

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  void _getCurrentLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.always || permission == LocationPermission.whileInUse) {
      Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      setState(() {
        _currentLocation = "${position.latitude}, ${position.longitude}";
      });
    } else {
      setState(() {
        _currentLocation = "Location permission denied";
      });
    }
  }

  void _toggleLocation() {
    setState(() {
      if (_isLiveLocationEnabled) {
        _getCurrentLocation();
      } else {
        setState(() {
          _currentLocation = "Location selection is enabled";
        });
      }
    });
    }

        String _getGreeting() {
      final hour = DateTime.now().hour;
      if (hour < 12) return "Good Morning!";
      if (hour < 18) return "Good Afternoon!";
      return "Good Evening!";
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: const Color(0xFF24114B),
        body: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(),
              _buildSearchBar(),
              _buildAdSection(),
              _buildActionButtons(),
              _buildQuickServices(),
              _buildFeaturedServices(),
              _buildRecommendedServices(),
            ],
          ),
        ),
      );
    }

    Widget _buildHeader() {
      return Container(
        padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
        decoration: const BoxDecoration(
          color: Color(0xFF522999),
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getGreeting(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          color: Colors.white70,
                          size: 16,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          _currentLocation,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                IconButton(
                  icon: Icon(
                    _isLiveLocationEnabled ? Icons.my_location : Icons.location_searching,
                    color: Colors.white,
                  ),
                  onPressed: _toggleLocation,
                ),
              ],
            ),
          ],
        ),
      );
    }

    Widget _buildSearchBar() {
      return Padding(
        padding: const EdgeInsets.all(20.0),
        child: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search services...',
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
            prefixIcon: Icon(Icons.search),
          ),
          onSubmitted: (value) {
            // Perform search logic here
          },
        ),
      );
    }


  Widget _buildAdSection() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6A359C), Color(0xFF804FB3)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Special Offer!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '20% off on all Tire Change this week',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () {
                    // ضع هنا الأكشن عند الضغط
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF6A359C),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                  ),
                  child: const Text(
                    'Book Now',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              'assets/tire_change.jpg', // استبدل بمسار الصورة
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: const Duration(milliseconds: 500))
        .slideX(begin: -0.2, end: 0);
  }


  Widget _buildActionButtons() {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            Expanded(
              child: _buildActionButton(
                icon: Icons.car_crash,
                label: 'Emergency',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EmergencyServicesScreen()),
                  );
                },
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: _buildActionButton(
                icon: Icons.chat,
                label: 'AI Assistant',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AIChatScreen()),
                  );
                },
              ),
            ),
          ],
        ),
      );
    }

    Widget _buildActionButton({
      required IconData icon,
      required String label,
      required VoidCallback onTap,
    }) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            color: const Color(0xFF522999),
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            children: [
              Icon(icon, color: Colors.white, size: 30),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    Widget _buildQuickServices() {
      final servicesToShow = _showAll ? _allServices : _allServices.take(4).toList();

      return Column(
        children: [
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(15),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 0.8,
            ),
            itemCount: servicesToShow.length,
            itemBuilder: (context, index) => _buildServiceItem(servicesToShow[index]),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: Colors.white),
            onPressed: () {
              setState(() {
                _showAll = !_showAll;
              });
            },
            child: Text(_showAll ? "See Less" : "See More"),
          ),
        ],
      );
    }


    Widget _buildServiceItem(Map<String, dynamic> service) {
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ServiceLocationsScreen(serviceType: service['label'])),
          );
        },
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFF522999),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Icon(service['icon'], color: Colors.white, size: 30),
            ),
            const SizedBox(height: 8),
            Text(
              service['label'],
              style: const TextStyle(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    Widget _buildFeaturedServices() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              "Featured Services",
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 200,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              children: [
                _buildFeaturedCard(
                  "Full Inspection",
                  "assets/full inspection.jpg",
                  FullInspectionScreen(

                  ),
                ),

                _buildFeaturedCard("Tire Change", "assets/tire_change.jpg", TireChangeScreen()),
                _buildFeaturedCard("Electrical Service", "assets/electrical_service.jpg", ElectricalServiceScreen() as Widget),
              ],
            ),
          ),
        ],
      );
    }

    Widget _buildFeaturedCard(String title, String imagePath, Widget screen) {
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screen),
          );
        },
        child: Container(
          width: 160,
          margin: const EdgeInsets.only(right: 15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            image: DecorationImage(
              image: AssetImage(imagePath),
              fit: BoxFit.cover,
            ),
          ),
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.6),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    Widget _buildRecommendedServices() {
      return Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Recommended for You",
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildRecommendedItem("Services to your place"),
            _buildRecommendedItem("All Car Services"),
          ],
        ),
      );
    }

    Widget _buildRecommendedItem(String serviceName) {
      return GestureDetector(
        onTap: () {
          switch (serviceName) {
            case "Services to your place":
              Navigator.push(context, MaterialPageRoute(builder: (context) => ServicesToYourPlaceScreen()));
              break;
            case "All Car Services":
              Navigator.push(context, MaterialPageRoute(builder: (context) => AllCarServicesScreen()));

          }
        },
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: const Color(0xFF522999),
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(Icons.build, color: Colors.white, size: 30),
              const SizedBox(width: 15),
              Text(
                serviceName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      );
    }
  }