import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';
import 'AuthScreen.dart';

class OnboardingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: PageView(
              children: const [PageOne(), PageTwo(), PageThree()],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: ElevatedButton(
              onPressed: () async {
                SharedPreferences prefs = await SharedPreferences.getInstance();
                await prefs.setBool('is_first_time', false);
                Get.off(() => AuthScreen());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF522999),
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text("Get Started", style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
class PageOne extends StatelessWidget {
  const PageOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset("assets/we can.jpg", height: 250),
        const SizedBox(height: 20),
        const Text(
          "Welcome to MyCar",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF24114B)),
        ),
        const SizedBox(height: 10),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            "Manage your car care smarter with our all-in-one solution",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, color: Color(0xFF522999)),
          ),
        ),
      ],
    );
  }
}

class PageTwo extends StatelessWidget {
  const PageTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset("assets/Tow truck service.jpeg", height: 250),
        const SizedBox(height: 20),
        const Text(
          "AI Diagnostics",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF24114B)),
        ),
        const SizedBox(height: 10),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            "Instant vehicle health checks using advanced artificial intelligence",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, color: Color(0xFF522999)),
          ),
        ),
      ],
    );
  }
}

class PageThree extends StatelessWidget {
  const PageThree({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset("assets/sevices.jpg", height: 250),
        const SizedBox(height: 20),
        const Text(
          "Premium Services",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF24114B)),
        ),
        const SizedBox(height: 10),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            "Book maintenance & emergency services with one tap",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, color: Color(0xFF522999)),
          ),
        ),
      ],
    );
  }
}

class PageFour extends StatelessWidget {
  const PageFour({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset("assets/servces car.jpeg", height: 250),
        const SizedBox(height: 20),
        const Text(
          "Reliable Support",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF24114B)),
        ),
        const SizedBox(height: 10),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            "24/7 assistance for all your vehicle needs",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, color: Color(0xFF522999)),
          ),
        ),
      ],
    );
  }
}


