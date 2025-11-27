import 'package:flutter/material.dart';
import '../services/auth_service.dart';

// Convert to StatefulWidget
class AdminSignupScreen extends StatefulWidget {
  const AdminSignupScreen({super.key});

  @override
  State<AdminSignupScreen> createState() => _AdminSignupScreenState();
}

class _AdminSignupScreenState extends State<AdminSignupScreen> {
  final AuthService _authService = AuthService();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _shopNameController = TextEditingController();
  final TextEditingController _shopLocationController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    _shopNameController.dispose();
    _shopLocationController.dispose();
    super.dispose();
  }

  Future<void> _signupAdmin() async {
    if (_fullNameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _passwordController.text.isEmpty ||
        _phoneController.text.isEmpty ||
        _shopNameController.text.isEmpty ||
        _shopLocationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    setState(() => _isLoading = true);

    // Step 1: Create shopkeeper basic account
    String? error = await _authService.signUpShopkeeperBasic(
      fullName: _fullNameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
      phoneNumber: _phoneController.text.trim(),
    );

    if (error == null) {
      // Step 2: Complete shopkeeper signup with shop details
      error = await _authService.completeShopkeeperSignUp(
        shopName: _shopNameController.text.trim(),
        location: _shopLocationController.text.trim(),
        logoUrl: null, // Can add image picker later
      );
    }

    setState(() => _isLoading = false);

    if (error == null) {
      Navigator.pushNamedAndRemoveUntil(
          context, '/admin_dashboard', (route) => false);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F7),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back Button
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
              const SizedBox(height: 20),

              // Title
              const Text(
                'Admin Sign Up',
                style: TextStyle(
                  color: Color(0xFF3B4A79),
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),

              // Input Fields (passing controllers)
              _buildInputField('Full name', controller: _fullNameController),
              _buildInputField('Email', controller: _emailController),
              _buildInputField('Password',
                  controller: _passwordController, isPassword: true),
              _buildInputField('Phone number',
                  controller: _phoneController, isNumeric: true),

              const Divider(height: 30, thickness: 1.5),

              // Admin Specific Fields
              const Text(
                'Shop Details (Required)',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF9370DB)),
              ),
              _buildInputField('Shop Name', controller: _shopNameController),
              //_buildInputField('Shop ID (e.g., A001)',
              //controller: _shopIDController),

              // --- FIELD: Shop Location ---
              _buildInputField('Shop Location (Address)',
                  controller: _shopLocationController),
              // --- END FIELD ---

              const SizedBox(height: 50),

              // Signup Button
              _buildGradientButton(
                text: 'Create Admin Account',
                onPressed:
                    _signupAdmin, // Correctly calls the navigation function
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper Widgets (remains the same)
  Widget _buildInputField(String label,
      {TextEditingController? controller,
      bool isPassword = false,
      bool isNumeric = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
                fontSize: 18,
                color: Colors.black87,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            height: 45,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black26),
              borderRadius: BorderRadius.circular(5),
            ),
            child: TextField(
              controller: controller,
              obscureText: isPassword,
              keyboardType:
                  isNumeric ? TextInputType.phone : TextInputType.text,
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.symmetric(horizontal: 10),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGradientButton(
      {required String text, required VoidCallback onPressed}) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3B4A79).withOpacity(0.5),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        gradient: const LinearGradient(
          colors: [Color(0xFF3B4A79), Color(0xFF6A6BB6)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
