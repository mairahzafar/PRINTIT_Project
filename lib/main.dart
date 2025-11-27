import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
// Customer Screens
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_page.dart';
import 'screens/shops_screen.dart';
import 'screens/order_print_page.dart';
import 'screens/payment_screen.dart';

// Admin Screens
import 'screens/admin_dashboard.dart';
import 'screens/create_shop_screen.dart';
import 'screens/set_prices_screen.dart';
import 'screens/admin_login_screen.dart';
import 'screens/admin_signup_screen.dart';
import 'screens/admin_order_details_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  Stripe.publishableKey =
      'pk_test_51SXL8GBfsFS4uToP0U4AR8t4Tn5izozJNodCHSIIsZl5dpWT0vDRnpSDQhZ0SeA2Cdi4HmbnKo7cXGflOX0OgpFA00UsQNPQSv';
  runApp(const PrintITApp());
}

class PrintITApp extends StatelessWidget {
  const PrintITApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PrintIT App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        primaryColor: const Color(0xFF4C75B1),
        hintColor: const Color(0xFF9370DB),
        scaffoldBackgroundColor: const Color(0xFFFAF7F7),
        appBarTheme: const AppBarTheme(
          color: Color(0xFFC7C7EB),
        ),
      ),
      home: const FirebaseInitializer(),
    );
  }
}

/// Widget to handle Firebase initialization with a loading screen
class FirebaseInitializer extends StatefulWidget {
  const FirebaseInitializer({super.key});

  @override
  State<FirebaseInitializer> createState() => _FirebaseInitializerState();
}

class _FirebaseInitializerState extends State<FirebaseInitializer> {
  bool _initialized = false;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _initializeFirebase();
  }

  Future<void> _initializeFirebase() async {
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      setState(() {
        _initialized = true;
      });
    } catch (e) {
      print('Firebase initialization error: $e');
      setState(() {
        _error = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Show error screen
    if (_error) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              const Text(
                'Failed to initialize app',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _error = false;
                    _initialized = false;
                  });
                  _initializeFirebase();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    // Show loading screen while initializing
    if (!_initialized) {
      return const Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text(
                'Initializing PrintIT...',
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      );
    }

    // Once initialized, show the main app with routes
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PrintIT App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        primaryColor: const Color(0xFF4C75B1),
        hintColor: const Color(0xFF9370DB),
        scaffoldBackgroundColor: const Color(0xFFFAF7F7),
        appBarTheme: const AppBarTheme(
          color: Color(0xFFC7C7EB),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/home': (context) => const HomePage(),
        '/shops': (context) => const ShopsScreen(),
        '/order_print': (context) => const OrderPrintPage(),
        '/payment': (context) => const PaymentScreen(),
        '/admin_login': (context) => const AdminLoginScreen(),
        '/admin_signup': (context) => const AdminSignupScreen(),
        '/admin_dashboard': (context) => const AdminDashboard(),
        '/create_shop': (context) => const CreateShopScreen(),
        '/set_prices': (context) => const SetPricesScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/admin_order_details') {
          final args = settings.arguments as Map<String, String>?;

          if (args == null ||
              !args.containsKey('orderId') ||
              !args.containsKey('customerName')) {
            return MaterialPageRoute(
              builder: (context) => const AdminOrderDetailsScreen(
                orderId: 'ERROR_NO_ID',
                customerName: 'Unknown Customer',
              ),
            );
          }

          final String orderId = args['orderId']!;
          final String customerName = args['customerName']!;

          return MaterialPageRoute(
            builder: (context) {
              return AdminOrderDetailsScreen(
                orderId: orderId,
                customerName: customerName,
              );
            },
          );
        }
        return null;
      },
    );
  }
}
