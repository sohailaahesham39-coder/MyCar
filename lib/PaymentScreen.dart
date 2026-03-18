import 'package:flutter/material.dart';
import 'package:awesome_notifications/awesome_notifications.dart';

class PaymentScreen extends StatefulWidget {
  final String serviceName;
  final double cost;
  final String location;

  PaymentScreen({
    required this.serviceName,
    required this.cost,
    required this.location,
  });

  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String? _selectedPaymentMethod;
  final _formKey = GlobalKey<FormState>();

  // Controllers for input fields
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _expiryDateController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();
  final TextEditingController _paypalEmailController = TextEditingController();
  final TextEditingController _paypalPasswordController = TextEditingController();
  final TextEditingController _walletIdController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initializeNotifications();
  }

  void _initializeNotifications() {
    AwesomeNotifications().initialize(
      'resource://drawable/res_app_icon',
      [
        NotificationChannel(
          channelKey: 'payment_success',
          channelName: 'Payment Notifications',
          channelDescription: 'Notifications for successful payments',
          defaultColor: Color(0xFF522999),
          importance: NotificationImportance.High,
          ledColor: Colors.white,
        )
      ],
    );
  }

  Future<void> _showNotification() async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: 1,
        channelKey: 'payment_success',
        title: '🎉 Payment Successful!',
        body: 'Your payment has been processed successfully!',
        notificationLayout: NotificationLayout.BigText,
      ),
    );
  }

  void _processPayment() {
    if (_formKey.currentState!.validate()) {
      _showNotification();
      Navigator.push(context, MaterialPageRoute(builder: (context) => SuccessScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Payment"), backgroundColor: Color(0xFF522999)),
      backgroundColor: Color(0xFF24114B),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildServiceDetails(),
              SizedBox(height: 20),
              _buildPaymentOptions(),
              SizedBox(height: 20),
              if (_selectedPaymentMethod != null) _buildPaymentDetails(),
              SizedBox(height: 30),
              _buildConfirmButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildServiceDetails() {
    return ListTile(
      leading: Icon(Icons.receipt, color: Colors.white, size: 30),
      title: Text(widget.serviceName, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
      subtitle: Text("Location: ${widget.location}", style: TextStyle(color: Colors.white70)),
    );
  }

  Widget _buildPaymentOptions() {
    return Column(
      children: [
        _buildPaymentMethodTile(Icons.credit_card, "Credit Card"),
        _buildPaymentMethodTile(Icons.paypal, "PayPal"),
        _buildPaymentMethodTile(Icons.account_balance_wallet, "Wallet"),
      ],
    );
  }

  Widget _buildPaymentMethodTile(IconData icon, String method) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(method, style: TextStyle(color: Colors.white)),
      trailing: Radio(
        value: method,
        groupValue: _selectedPaymentMethod,
        onChanged: (value) {
          setState(() {
            _selectedPaymentMethod = value.toString();
          });
        },
      ),
    );
  }

  Widget _buildPaymentDetails() {
    switch (_selectedPaymentMethod) {
      case "Credit Card":
        return _buildCreditCardFields();
      case "PayPal":
        return _buildPayPalFields();
      case "Wallet":
        return _buildWalletFields();
      default:
        return Container();
    }
  }

  Widget _buildCreditCardFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(_cardNumberController, "Card Number", Icons.credit_card, TextInputType.number, 16),
        _buildTextField(_expiryDateController, "Expiry Date (MM/YY)", Icons.date_range, TextInputType.datetime, 5),
        _buildTextField(_cvvController, "CVV", Icons.lock, TextInputType.number, 3),
      ],
    );
  }

  Widget _buildPayPalFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(_paypalEmailController, "PayPal Email", Icons.email, TextInputType.emailAddress, 50),
        _buildTextField(_paypalPasswordController, "PayPal Password", Icons.lock, TextInputType.text, 20, isPassword: true),
      ],
    );
  }

  Widget _buildWalletFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(_walletIdController, "Wallet ID", Icons.account_balance_wallet, TextInputType.text, 20),
      ],
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon, TextInputType type, int maxLength, {bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: TextFormField(
        controller: controller,
        keyboardType: type,
        obscureText: isPassword,
        maxLength: maxLength,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.white70),
          labelText: label,
          labelStyle: TextStyle(color: Colors.white70),
          filled: true,
          fillColor: Colors.white.withOpacity(0.1),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) return "Please enter $label";
          return null;
        },
      ),
    );
  }

  Widget _buildConfirmButton() {
    return Center(
      child: ElevatedButton(
        onPressed: _processPayment,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.greenAccent,
          foregroundColor: Colors.black,
          padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        child: Text("Confirm Payment"),
      ),
    );
  }
}

class SuccessScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF36175E),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, color: Colors.greenAccent, size: 80),
              SizedBox(height: 20),
              Text("Payment Successful!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.greenAccent, foregroundColor: Colors.black),
                child: Text("Back to Home"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
