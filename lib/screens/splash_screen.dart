/*import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../models/user_model.dart';
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _checkAuthState();
  }

  Future<void> _checkAuthState() async {
    await Future.delayed(const Duration(seconds: 2)); // Show splash for 2 seconds

    if (_authService.currentUser != null) {
      // User is logged in, check user type
      UserType? userType = await _authService.getUserType();
      
      if (userType == UserType.customer) {
        Navigator.pushReplacementNamed(context, '/home');
      } else if (userType == UserType.shopkeeper) {
        Navigator.pushReplacementNamed(context, '/admin_dashboard');
      } else {
        // User type not found, go to login
        Navigator.pushReplacementNamed(context, '/login');
      }
    } else {
      // No user logged in, go to login
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F7),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Printer Icon
              const Icon(Icons.print, size: 120, color: Color(0xFF9370DB)),
              const SizedBox(height: 20),

              // App Title
              const Text(
                'PrintIT',
                style: TextStyle(
                  color: Color(0xFF9370DB),
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'Print Smart. Pick Easy.',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 80),

              // Call to Action
              const Text(
                'Hurry up! get your work printed deadlines are close.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 50),

              // Role Selection
              const Text(
                'Choose your Role',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Customer Button
                  _buildRoleButton(
                    context,
                    'Customer',
                    const Color(0xFF4C75B1),
                    '/login', // Correctly navigates to Customer Login
                  ),
                  const SizedBox(width: 20),

                  // Shop Keeper Button
                  _buildRoleButton(
                    context,
                    'Shop Keeper',
                    const Color.fromRGBO(59, 74, 121, 1),
                    '/admin_login', // Correctly navigates to Admin Login
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper Widget for Role Buttons
  Widget _buildRoleButton(
      BuildContext context, String text, Color color, String routeName) {
    return ElevatedButton(
      onPressed: () {
        // This MUST be the push action. It only runs when the button is pressed.
        // It should NOT be using pushReplacementNamed here.
        Navigator.pushNamed(context, routeName);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 5,
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../models/user_model.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _checkAuthState();
  }

  Future<void> _checkAuthState() async {
    await Future.delayed(const Duration(seconds: 2));

    if (_authService.currentUser != null) {
      UserType? userType = await _authService.getUserType();

      if (userType == UserType.customer) {
        Navigator.pushReplacementNamed(context, '/home');
      } else if (userType == UserType.shopkeeper) {
        Navigator.pushReplacementNamed(context, '/admin_dashboard');
      } else {
        Navigator.pushReplacementNamed(context, '/login');
      }
    } else {
      // Show role selection screen instead of auto-navigating
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F7),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.print, size: 120, color: Color(0xFF9370DB)),
              const SizedBox(height: 20),
              const Text(
                'PrintIT',
                style: TextStyle(
                  color: Color(0xFF9370DB),
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'Print Smart. Pick Easy.',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 80),
              const Text(
                'Hurry up! get your work printed deadlines are close.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 50),

              // Only show role selection if no user is logged in
              if (_authService.currentUser == null) ...[
                const Text(
                  'Choose your Role',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildRoleButton(
                      context,
                      'Customer',
                      const Color(0xFF4C75B1),
                      '/login',
                    ),
                    const SizedBox(width: 20),
                    _buildRoleButton(
                      context,
                      'Shop Keeper',
                      const Color.fromRGBO(59, 74, 121, 1),
                      '/admin_login',
                    ),
                  ],
                ),
              ] else
                const CircularProgressIndicator(color: Color(0xFF9370DB)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleButton(
      BuildContext context, String text, Color color, String routeName) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pushNamed(context, routeName);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 5,
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _showRoleSelection = false;

  @override
  void initState() {
    super.initState();
    _prepareSplash();
  }

  Future<void> _prepareSplash() async {
    // Force logout
    await FirebaseAuth.instance.signOut();

    // Optional: extra safety delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Splash delay
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _showRoleSelection = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F7),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.print, size: 120, color: Color(0xFF9370DB)),
              const SizedBox(height: 20),
              const Text(
                'PrintIT',
                style: TextStyle(
                  color: Color(0xFF9370DB),
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'Print Smart. Pick Easy.',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 80),
              const Text(
                'Hurry up! get your work printed deadlines are close.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 50),

              // Show role selection after splash delay
              if (_showRoleSelection) ...[
                const Text(
                  'Choose your Role',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildRoleButton(
                      context,
                      'Customer',
                      const Color(0xFF4C75B1),
                      '/login',
                    ),
                    const SizedBox(width: 20),
                    _buildRoleButton(
                      context,
                      'Shop Keeper',
                      const Color.fromRGBO(59, 74, 121, 1),
                      '/admin_login',
                    ),
                  ],
                ),
              ] else
                const CircularProgressIndicator(color: Color(0xFF9370DB)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleButton(
      BuildContext context, String text, Color color, String routeName) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pushReplacementNamed(context, routeName);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 5,
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}*/
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _showRoleSelection = false;

  @override
  void initState() {
    super.initState();
    _prepareSplash();
  }

  Future<void> _prepareSplash() async {
    // Force logout every time
    await FirebaseAuth.instance.signOut();

    // Optional safety delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Splash display duration
    await Future.delayed(const Duration(seconds: 2));

    // Show role selection
    if (mounted) {
      setState(() {
        _showRoleSelection = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F7),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.print, size: 120, color: Color(0xFF9370DB)),
              const SizedBox(height: 20),
              const Text(
                'PrintIT',
                style: TextStyle(
                  color: Color(0xFF9370DB),
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'Print Smart. Pick Easy.',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 80),
              const Text(
                'Hurry up! get your work printed deadlines are close.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 50),

              // Show role selection after splash
              if (_showRoleSelection) ...[
                const Text(
                  'Choose your Role',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildRoleButton(
                        context, 'Customer', const Color(0xFF4C75B1), '/login'),
                    const SizedBox(width: 20),
                    _buildRoleButton(context, 'Shop Keeper',
                        const Color.fromRGBO(59, 74, 121, 1), '/admin_login'),
                  ],
                ),
              ] else
                const CircularProgressIndicator(color: Color(0xFF9370DB)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleButton(
      BuildContext context, String text, Color color, String routeName) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pushReplacementNamed(context, routeName);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 5,
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}
