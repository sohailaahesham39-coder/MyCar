// 3. Updated AuthScreen with Firebase Authentication:
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';
import 'widgets/DashboardScreen.dart';

class AuthScreen extends StatefulWidget {
  @override
  _AuthScreenState createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final _loginFormKey = GlobalKey<FormState>();
  final _signupFormKey = GlobalKey<FormState>();
  bool _isLoading = false;

  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  static const _primaryColor = Color(0xFF24114B);
  static const _secondaryColor = Color(0xFF522999);
  static const _textColor = Colors.white;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final User? user = _auth.currentUser;
    if (user != null) {
      Get.offAll(() => DashboardScreen());
    }
  }

  Future<void> _saveUserData(User user) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', user.displayName ?? _fullNameController.text);
    await prefs.setString('email', user.email ?? _emailController.text);
    await prefs.setString('phone', _phoneController.text);
    await prefs.setBool('isLoggedIn', true);
  }

  // Email & Password Sign In
  Future<void> _signInWithEmailAndPassword() async {
    try {
      setState(() => _isLoading = true);
      final UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      if (userCredential.user != null) {
        await _saveUserData(userCredential.user!);
        Get.offAll(() => DashboardScreen());
      }
    } on FirebaseAuthException catch (e) {
      _showErrorSnackbar(e.message ?? 'Sign in failed');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // Email & Password Registration
  Future<void> _registerWithEmailAndPassword() async {
    try {
      setState(() => _isLoading = true);
      final UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      if (userCredential.user != null) {
        // Update display name
        await userCredential.user!.updateDisplayName(_fullNameController.text);
        await _saveUserData(userCredential.user!);
        Get.offAll(() => DashboardScreen());
      }
    } on FirebaseAuthException catch (e) {
      _showErrorSnackbar(e.message ?? 'Registration failed');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // Google Sign In
  Future<void> _signInWithGoogle() async {
    try {
      setState(() => _isLoading = true);

      // Trigger the Google Sign In flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        setState(() => _isLoading = false);
        return; // User canceled sign in
      }

      // Get authentication details from Google
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      // Create Firebase credential
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in with Firebase
      final UserCredential userCredential = await _auth.signInWithCredential(credential);

      if (userCredential.user != null) {
        await _saveUserData(userCredential.user!);
        Get.offAll(() => DashboardScreen());
      }
    } catch (e) {
      _showErrorSnackbar('Google sign in failed: ${e.toString()}');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showErrorSnackbar(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_primaryColor, _secondaryColor],
          ),
        ),
        child: Stack(
          children: [
            _buildPageView(),
            _buildHeader(),
            _buildBottomNavigation(),
            if (_isLoading)
              Container(
                color: Colors.black54,
                child: Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageView() {
    return PageView(
      controller: _pageController,
      onPageChanged: (index) => setState(() => _currentPage = index),
      children: [
        _buildLoginForm(),
        _buildSignupForm(),
      ],
    );
  }

  Widget _buildHeader() {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 40,
      left: 0,
      right: 0,
      child: AnimatedSwitcher(
        duration: Duration(milliseconds: 300),
        child: Column(
          key: ValueKey<int>(_currentPage),
          children: [
            Text(
              _currentPage == 0 ? "Welcome Back" : "Create Account",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: _textColor),
            ),
            SizedBox(height: 12),
            Text(
              _currentPage == 0 ? "Sign in to continue" : "Join our community",
              style: TextStyle(color: _textColor.withOpacity(0.8), fontSize: 16),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 500.ms);
  }

  Widget _buildLoginForm() {
    return _buildAuthForm(
      formKey: _loginFormKey,
      fields: [
        _buildInputField(icon: Icons.email, hint: "Email Address", controller: _emailController, validator: _validateEmail),
        _buildInputField(icon: Icons.lock, hint: "Password", isPassword: true, controller: _passwordController, validator: _validatePassword),
      ],
    );
  }

  Widget _buildSignupForm() {
    return _buildAuthForm(
      formKey: _signupFormKey,
      fields: [
        _buildInputField(icon: Icons.person, hint: "Full Name", controller: _fullNameController, validator: _validateName),
        _buildInputField(icon: Icons.email, hint: "Email Address", controller: _emailController, validator: _validateEmail),
        _buildInputField(icon: Icons.phone, hint: "Phone Number", controller: _phoneController, validator: _validatePhone),
        _buildInputField(icon: Icons.lock, hint: "Password", isPassword: true, controller: _passwordController, validator: _validatePassword),
      ],
    );
  }

  Widget _buildAuthForm({required GlobalKey<FormState> formKey, required List<Widget> fields}) {
    return Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                Image.asset('assets/car.png', height: 150),
                SizedBox(height: 20),
                ...fields,
                SizedBox(height: 20),
                _buildSocialLoginButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required IconData icon,
    required String hint,
    bool isPassword = false,
    required TextEditingController controller,
    required String? Function(String?) validator,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        validator: validator,
        obscureText: isPassword,
        style: TextStyle(color: _textColor),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: _textColor.withOpacity(0.7)),
          hintText: hint,
          hintStyle: TextStyle(color: _textColor.withOpacity(0.5)),
          filled: true,
          fillColor: Colors.white10,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
        ),
      ),
    );
  }

  Widget _buildSocialLoginButtons() {
    return Column(
      children: [
        SizedBox(height: 20),
        Text("Or sign in with", style: TextStyle(color: Colors.white70)),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSocialButton(FontAwesomeIcons.google, "Google", Color(0xFFAF88B2), _signInWithGoogle),
            SizedBox(width: 20),
            _buildSocialButton(FontAwesomeIcons.facebook, "Facebook", Color(0xFFAF88B2), () {
              // Implement Facebook sign-in here if needed
              print("Facebook Sign-In");
            }),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton(IconData icon, String label, Color color, VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: Colors.white),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Positioned(
      bottom: 40,
      left: 0,
      right: 0,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30),
            child: ElevatedButton(
              onPressed: _isLoading ? null : _validateAndSubmit,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                padding: EdgeInsets.symmetric(vertical: 15),
                minimumSize: Size(double.infinity, 0),
              ),
              child: Text(
                _currentPage == 0 ? "Sign In" : "Create Account",
                style: TextStyle(color: _primaryColor, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SizedBox(height: 15),
          GestureDetector(
            onTap: () {
              _pageController.animateToPage(
                _currentPage == 0 ? 1 : 0,
                duration: Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
            child: Text(
              _currentPage == 0 ? "Don't have an account? Sign Up" : "Already have an account? Sign In",
              style: TextStyle(color: Colors.white70),
            ),
          ),
        ],
      ),
    );
  }

  void _validateAndSubmit() async {
    final formKey = _currentPage == 0 ? _loginFormKey.currentState : _signupFormKey.currentState;
    if (formKey!.validate()) {
      if (_currentPage == 0) {
        await _signInWithEmailAndPassword();
      } else {
        await _registerWithEmailAndPassword();
      }
    }
  }

  String? _validateEmail(String? value) => value != null && value.contains('@') ? null : "Enter a valid email";
  String? _validatePhone(String? value) => value != null && value.length >= 10 ? null : "Enter a valid phone number";
  String? _validatePassword(String? value) => value != null && value.length >= 6 ? null : "Password must be at least 6 characters";
  String? _validateName(String? value) => value != null && value.isNotEmpty ? null : "Full name is required";
}

