import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'firebase_options.dart'; // Auto generated file from flutterfire configure
import 'AuthScreen.dart';
import 'obordingScreen.dart';
import 'widgets/MainScreen.dart'; // Make sure this points to where HomeScreen is located

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  SharedPreferences prefs = await SharedPreferences.getInstance();

  bool isFirstTime = prefs.getBool('isFirstTime') ?? true;

  // Check Firebase auth state instead of SharedPreferences
  bool isLoggedIn = FirebaseAuth.instance.currentUser != null;

  // Update SharedPreferences based on Firebase state
  if (isLoggedIn) {
    await prefs.setBool('isLoggedIn', true);
  }

  runApp(MyApp(isFirstTime: isFirstTime, isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isFirstTime;
  final bool isLoggedIn;

  const MyApp({super.key, required this.isFirstTime, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF522999), // Set your primary color
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF522999),
          primary: const Color(0xFF522999),
          secondary: const Color(0xFFAF88B2),
        ),
      ),
      home: LogoScreen(isFirstTime: isFirstTime, isLoggedIn: isLoggedIn),
    );
  }
}

// Logo splash screen that shows first and then determines the appropriate next screen
class LogoScreen extends StatefulWidget {
  final bool isFirstTime;
  final bool isLoggedIn;

  const LogoScreen({super.key, required this.isFirstTime, required this.isLoggedIn});

  @override
  _LogoScreenState createState() => _LogoScreenState();
}

class _LogoScreenState extends State<LogoScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..forward();

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    // Listen for Firebase auth state changes
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user != null) {
        // Update shared preferences when user logs in
        _updateUserLoginStatus(true);
      }
    });

    Future.delayed(const Duration(seconds: 3), () {
      if (widget.isLoggedIn) {
        Get.offAll(() => const HomeScreen());  // Goes directly to HomeScreen
      } else if (widget.isFirstTime) {
        Get.offAll(() => OnboardingScreen());
      } else {
        Get.offAll(() => AuthScreen());
      }
    });
  }

  // Helper method to update login status in shared preferences
  Future<void> _updateUserLoginStatus(bool status) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', status);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Image.asset('assets/car.png', height: 250, width: 250),
              ),
            ),
            SlideTransition(
              position: _slideAnimation,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: const Text(
                  'MyCar',
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}