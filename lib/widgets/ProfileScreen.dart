import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';

import '../AuthScreen.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _birthController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    setState(() => _isLoading = true);

    try {
      // الحصول على بيانات المستخدم من Firebase
      User? currentUser = _auth.currentUser;

      if (currentUser != null) {
        // تفصيل الاسم الكامل إلى الاسم الأول والأخير (إذا كان متاحاً)
        String fullName = currentUser.displayName ?? '';
        List<String> nameParts = fullName.split(' ');

        String firstName = nameParts.isNotEmpty ? nameParts[0] : '';
        String lastName = nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';

        // تعيين البيانات من Firebase
        _firstNameController.text = firstName;
        _lastNameController.text = lastName;
        _emailController.text = currentUser.email ?? '';

        // استرجاع البيانات الإضافية من SharedPreferences
        SharedPreferences prefs = await SharedPreferences.getInstance();
        _birthController.text = prefs.getString('birth') ?? '';
        _genderController.text = prefs.getString('gender') ?? '';
      } else {
        // إذا لم يكن هناك مستخدم، استرجاع البيانات من SharedPreferences فقط
        SharedPreferences prefs = await SharedPreferences.getInstance();
        _firstNameController.text = prefs.getString('first_name') ?? '';
        _lastNameController.text = prefs.getString('last_name') ?? '';
        _emailController.text = prefs.getString('email') ?? '';
        _birthController.text = prefs.getString('birth') ?? '';
        _genderController.text = prefs.getString('gender') ?? '';
      }
    } catch (e) {
      print('Error loading user data: $e');
      _showSnackBar('Error loading profile data', isError: true);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _saveUserData() async {
    setState(() => _isLoading = true);

    try {
      // حفظ الاسم الكامل في Firebase
      User? currentUser = _auth.currentUser;

      if (currentUser != null) {
        // تحديث الاسم الكامل في Firebase
        String fullName = '${_firstNameController.text} ${_lastNameController.text}'.trim();
        await currentUser.updateDisplayName(fullName);

        // لا يمكن تحديث البريد الإلكتروني مباشرة بدون إعادة المصادقة
        // سيتم تخزين البيانات الإضافية في SharedPreferences
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('first_name', _firstNameController.text);
        await prefs.setString('last_name', _lastNameController.text);
        await prefs.setString('birth', _birthController.text);
        await prefs.setString('gender', _genderController.text);

        _showSnackBar("Profile updated successfully!");
      }
    } catch (e) {
      print('Error saving user data: $e');
      _showSnackBar('Error updating profile', isError: true);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _logout() async {
    setState(() => _isLoading = true);

    try {
      // تسجيل الخروج من Firebase
      await _auth.signOut();

      // مسح البيانات المخزنة محلياً
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', false);

      // الانتقال لشاشة تسجيل الدخول
      Get.offAll(() => AuthScreen());
    } catch (e) {
      print('Error during logout: $e');
      _showSnackBar('Error logging out', isError: true);
      setState(() => _isLoading = false);
    }
  }

  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            _buildProfileForm(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF311B92), Color(0xFF512DA8), Color(0xFF673AB7), Color(0xFFffffff)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Center(
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 50, color: Colors.grey),
            ),
            Positioned(
              bottom: 0,
              right: 10,
              child: Icon(Icons.camera_alt, color: Colors.black, size: 20),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileForm() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _buildTextField("First Name", _firstNameController),
          _buildTextField("Last Name", _lastNameController),
          _buildTextField("Email", _emailController, enabled: false),
          _buildTextField("Birth", _birthController),
          _buildTextField("Gender", _genderController),
          SizedBox(height: 20),

          ElevatedButton(
            onPressed: _saveUserData,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black, // لون الزر الأسود 🖤
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
            ),
            child: Text("Save", style: TextStyle(color: Colors.white, fontSize: 16)),
          ),

          SizedBox(height: 20),

          TextButton(
            onPressed: _logout,
            child: Text(
              "Logout",
              style: TextStyle(color: Colors.purple, fontSize: 16, fontWeight: FontWeight.bold), // لون الزر البنفسجي 💜
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, {bool enabled = true}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextField(
        controller: controller,
        enabled: enabled,
        style: TextStyle(fontSize: 16),
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),
    );
  }
}