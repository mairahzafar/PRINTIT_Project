/*import 'package:flutter/material.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  // State variable to hold the currently selected payment method
  String? _selectedPaymentMethod;

  // List of available payment methods for the dropdown
  final List<String> _paymentMethods = [
    'Credit Card / Debit Card',
    'Bank Transfer (A/C)',
    'Mobile Wallet (e.g., Paytm, Google Pay)',
    'Cash on Delivery (COD)',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        // Use a back button to navigate back if needed, or remove it for a forced path
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Title
            const Text(
              'Payment Screen',
              style: TextStyle(
                color: Color(0xFF9370DB), // Light Purple Title
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),

            // Currency symbol/text placeholder
            const Text('Secure & Seamless Transaction',
                style: TextStyle(
                  fontSize: 25, // Adjusted font size for better fit
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF9370DB),
                )),
            const SizedBox(height: 30),

            // Form Fields
            _buildInputField('Full name'),
            _buildInputField('Email'),
            _buildInputField('Account#'),
            _buildInputField('Phone number'),
            // The Amount field now shows the 'Rs.' currency hint
            _buildInputField('Amount', isAmount: true),

            // Payment Method Dropdown (Updated Field)
            _buildPaymentMethodDropdown(),

            const SizedBox(height: 50),

            // Confirm Payment Button
            ElevatedButton(
              onPressed: () {
                // In a real app, you would validate fields and process payment here
                if (_selectedPaymentMethod == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Please select a Payment Method.')),
                  );
                  return;
                }

                // Navigate back to the Home page after successful payment
                Navigator.pushNamedAndRemoveUntil(
                    context, '/home', (route) => false);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4C75B1), // Dark Blue Button
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                elevation: 5,
              ),
              child: const Text(
                'Confirm Payment',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget for standard text inputs
  Widget _buildInputField(String label, {bool isAmount = false}) {
    final TextInputType keyboardType =
        isAmount ? TextInputType.number : TextInputType.text;
    final String prefixText = isAmount ? 'Rs. ' : '';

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
              keyboardType: keyboardType,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                border: InputBorder.none,
                isDense: true,
                prefixText: prefixText,
                prefixStyle: isAmount
                    ? const TextStyle(fontWeight: FontWeight.bold)
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // NEW: Helper widget for the Payment Method Dropdown
  Widget _buildPaymentMethodDropdown() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Payment Method',
            style: TextStyle(
                fontSize: 18,
                color: Colors.black87,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black26),
              borderRadius: BorderRadius.circular(5),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: _selectedPaymentMethod,
                hint: const Text('Select an option'),
                icon: const Icon(Icons.arrow_drop_down, color: Colors.black54),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedPaymentMethod = newValue;
                  });
                },
                items: _paymentMethods
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value, style: const TextStyle(fontSize: 16)),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}*/
/*import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String? _selectedPaymentMethod;

  final List<String> _paymentMethods = [
    'Credit Card / Debit Card',
    'Bank Transfer (A/C)',
    'Mobile Wallet (e.g., Paytm, Google Pay)',
    'Cash on Delivery (COD)',
  ];

  bool _isLoading = false;

  //final String _backendUrl = 'http://10.0.2.2:4242'; // ← Change this based on device

  // Use these URLs based on what you're testing on:

  // For Android Emulator:
  final String _backendUrl = 'http://10.0.2.2:4242';

  // For iOS Simulator:
  //final String _backendUrl = 'http://localhost:4242';

  // For Real Android/iOS Device:
  //final String _backendUrl = 'http://YOUR_COMPUTER_IP:4242';

  @override
  void initState() {
    super.initState();
    // Make sure Stripe publishable key is set in main.dart
    // Stripe.publishableKey = 'pk_test_XXXX';
  }

  // ----- NEW: Stripe Payment Function -----
  Future<void> _processStripePayment(double amount) async {
    setState(() => _isLoading = true);
    final scaffold = ScaffoldMessenger.of(context);

    try {
      // 1) Create PaymentIntent on backend
      final url = Uri.parse('$_backendUrl/create-payment-intent');
      final resp = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'amount': (amount * 100).toInt(), 'currency': 'usd'}),
      );

      if (resp.statusCode != 200) {
        throw Exception('Failed to create payment intent: ${resp.body}');
      }

      final body = jsonDecode(resp.body) as Map<String, dynamic>;
      final clientSecret = body['clientSecret'] as String?;
      if (clientSecret == null)
        throw Exception('clientSecret missing in response');

      // 2) Initialize PaymentSheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'PrintIT App',
        ),
      );

      // 3) Present PaymentSheet
      await Stripe.instance.presentPaymentSheet();

      // Payment successful
      // Payment successful
      await showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Payment Successful"),
          content: const Text("Your payment was processed successfully."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushNamedAndRemoveUntil(
                    context, '/home', (route) => false);
              },
              child: const Text("OK"),
            )
          ],
        ),
      );
    } on StripeException catch (e) {
      scaffold.showSnackBar(
        SnackBar(content: Text(e.error.message ?? 'Payment cancelled')),
      );
    } catch (e) {
      scaffold.showSnackBar(
        SnackBar(content: Text('Payment failed: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // ----- END Stripe Function -----

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Payment Screen',
              style: TextStyle(
                color: Color(0xFF9370DB),
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text('Secure & Seamless Transaction',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF9370DB),
                )),
            const SizedBox(height: 30),
            _buildInputField('Full name'),
            _buildInputField('Email'),
            _buildInputField('Account#'),
            _buildInputField('Phone number'),
            _buildInputField('Amount', isAmount: true),
            _buildPaymentMethodDropdown(),
            const SizedBox(height: 50),
            _isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () {
                      if (_selectedPaymentMethod == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Please select a Payment Method.')),
                        );
                        return;
                      }

                      // --- NEW: Stripe payment if Credit/Debit card selected ---
                      if (_selectedPaymentMethod ==
                          'Credit Card / Debit Card') {
                        // Get amount from the last input field
                        final amountController = _amountController.text.trim();
                        double amount = double.tryParse(amountController) ?? 0;
                        if (amount <= 0) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Enter a valid amount')));
                          return;
                        }
                        _processStripePayment(amount);
                      } else {
                        // Other payment methods: navigate home (existing logic)
                        Navigator.pushNamedAndRemoveUntil(
                            context, '/home', (route) => false);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4C75B1),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      elevation: 5,
                    ),
                    child: const Text(
                      'Confirm Payment',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  // Controller for amount field
  final TextEditingController _amountController = TextEditingController();

  Widget _buildInputField(String label, {bool isAmount = false}) {
    final TextInputType keyboardType =
        isAmount ? TextInputType.number : TextInputType.text;
    final String prefixText = isAmount ? 'Rs. ' : '';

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
              controller: isAmount ? _amountController : null,
              keyboardType: keyboardType,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                border: InputBorder.none,
                isDense: true,
                prefixText: prefixText,
                prefixStyle: isAmount
                    ? const TextStyle(fontWeight: FontWeight.bold)
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodDropdown() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Payment Method',
            style: TextStyle(
                fontSize: 18,
                color: Colors.black87,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black26),
              borderRadius: BorderRadius.circular(5),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: _selectedPaymentMethod,
                hint: const Text('Select an option'),
                icon: const Icon(Icons.arrow_drop_down, color: Colors.black54),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedPaymentMethod = newValue;
                  });
                },
                items: _paymentMethods
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value, style: const TextStyle(fontSize: 16)),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}*/
/*import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String? _selectedPaymentMethod;
  bool _isLoading = false;

  final TextEditingController _amountController = TextEditingController();

  final List<String> _paymentMethods = [
    'Credit Card / Debit Card',
    'Bank Transfer (A/C)',
    'Mobile Wallet (e.g., Paytm, Google Pay)',
    'Cash on Delivery (COD)',
  ];

  final String _backendUrl =
      'http://10.0.2.2:4242'; // Android emulator backend URL

  @override
  void initState() {
    super.initState();
    // Make sure Stripe publishable key is set in main.dart
    // Stripe.publishableKey = 'pk_test_XXXX';
  }

  // ----- Stripe Payment Function -----
  Future<void> _processStripePayment(double amount) async {
    setState(() => _isLoading = true);
    final scaffold = ScaffoldMessenger.of(context);

    try {
      // 1) Create PaymentIntent on backend
      final url = Uri.parse('$_backendUrl/create-payment-intent');
      final resp = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'amount': (amount * 100).toInt(), 'currency': 'usd'}),
      );

      if (resp.statusCode != 200) {
        throw Exception('Failed to create payment intent: ${resp.body}');
      }

      final body = jsonDecode(resp.body) as Map<String, dynamic>;
      final clientSecret = body['clientSecret'] as String?;
      if (clientSecret == null)
        throw Exception('clientSecret missing in response');

      // 2) Initialize PaymentSheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'PrintIT App',
        ),
      );

      // 3) Present PaymentSheet
      await Stripe.instance.presentPaymentSheet();

      // 4) Payment successful → show dialog
      await showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Payment Successful"),
          content: const Text("Your payment was processed successfully."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
                Navigator.pushNamedAndRemoveUntil(
                    context, '/home', (route) => false); // Go home
              },
              child: const Text("OK"),
            )
          ],
        ),
      );
    } on StripeException catch (e) {
      scaffold.showSnackBar(
        SnackBar(content: Text(e.error.message ?? 'Payment cancelled')),
      );
    } catch (e) {
      scaffold.showSnackBar(
        SnackBar(content: Text('Payment failed: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Payment Screen',
              style: TextStyle(
                color: Color(0xFF9370DB),
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text('Secure & Seamless Transaction',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF9370DB),
                )),
            const SizedBox(height: 30),
            _buildInputField('Full name'),
            _buildInputField('Email'),
            _buildInputField('Account#'),
            _buildInputField('Phone number'),
            _buildInputField('Amount', isAmount: true),
            _buildPaymentMethodDropdown(),
            const SizedBox(height: 50),
            _isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () async {
                      if (_selectedPaymentMethod == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Please select a Payment Method.')),
                        );
                        return;
                      }

                      if (_selectedPaymentMethod ==
                          'Credit Card / Debit Card') {
                        final amountText = _amountController.text.trim();
                        double amount = double.tryParse(amountText) ?? 0;
                        if (amount <= 0) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Enter a valid amount')),
                          );
                          return;
                        }

                        // Stripe payment with confirmation dialog
                        await _processStripePayment(amount);
                      } else {
                        // Other payment methods: show confirmation dialog
                        await showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text("Payment Successful"),
                            content: Text(
                                "Your payment via $_selectedPaymentMethod was processed successfully."),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context); // Close dialog
                                  Navigator.pushNamedAndRemoveUntil(
                                      context, '/home', (route) => false);
                                },
                                child: const Text("OK"),
                              )
                            ],
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4C75B1),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      elevation: 5,
                    ),
                    child: const Text(
                      'Confirm Payment',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(String label, {bool isAmount = false}) {
    final TextInputType keyboardType =
        isAmount ? TextInputType.number : TextInputType.text;
    final String prefixText = isAmount ? 'Rs. ' : '';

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
              controller: isAmount ? _amountController : null,
              keyboardType: keyboardType,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                border: InputBorder.none,
                isDense: true,
                prefixText: prefixText,
                prefixStyle: isAmount
                    ? const TextStyle(fontWeight: FontWeight.bold)
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodDropdown() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Payment Method',
            style: TextStyle(
                fontSize: 18,
                color: Colors.black87,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black26),
              borderRadius: BorderRadius.circular(5),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: _selectedPaymentMethod,
                hint: const Text('Select an option'),
                icon: const Icon(Icons.arrow_drop_down, color: Colors.black54),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedPaymentMethod = newValue;
                  });
                },
                items: _paymentMethods
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value, style: const TextStyle(fontSize: 16)),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}*/
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String? _selectedPaymentMethod;
  bool _isLoading = false;

  // Order details from navigation
  String? orderId;
  double? orderAmount;
  String? fileName;
  int? copies;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _accountController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  final List<String> _paymentMethods = [
    'Credit Card / Debit Card',
    'Bank Transfer (A/C)',
    'Mobile Wallet (e.g., Paytm, Google Pay)',
    'Cash on Delivery (COD)',
  ];

  final String _backendUrl = 'http://10.0.2.2:4242'; // Android emulator

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Get order details from navigation arguments
    final arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (arguments != null) {
      orderId = arguments['orderId'] as String?;
      orderAmount = arguments['amount'] as double?;
      fileName = arguments['fileName'] as String?;
      copies = arguments['copies'] as int?;
    }
  }

  // Update order status in Firestore after successful payment
  Future<void> _updateOrderPaymentStatus(String paymentMethod) async {
    if (orderId == null) return;

    try {
      await FirebaseFirestore.instance
          .collection('print_orders')
          .doc(orderId)
          .update({
        'paymentStatus': 'paid',
        'paymentMethod': paymentMethod,
        'paidAt': FieldValue.serverTimestamp(),
        'customerName': _nameController.text.trim(),
        'customerEmail': _emailController.text.trim(),
        'customerPhone': _phoneController.text.trim(),
      });
    } catch (e) {
      print('Error updating payment status: $e');
    }
  }

  // Stripe Payment Function
  Future<void> _processStripePayment() async {
    if (orderAmount == null || orderAmount! <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid order amount')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // 1. Create PaymentIntent on backend
      final url = Uri.parse('$_backendUrl/create-payment-intent');
      final resp = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'amount': (orderAmount! * 100).toInt(), // Convert to cents
          'currency': 'usd',
        }),
      );

      if (resp.statusCode != 200) {
        throw Exception('Failed to create payment intent: ${resp.body}');
      }

      final body = jsonDecode(resp.body) as Map<String, dynamic>;
      final clientSecret = body['clientSecret'] as String?;

      if (clientSecret == null) {
        throw Exception('clientSecret missing in response');
      }

      // 2. Initialize PaymentSheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'PrintIT App',
          style: ThemeMode.light,
        ),
      );

      // 3. Present PaymentSheet
      await Stripe.instance.presentPaymentSheet();

      // 4. Payment successful - update Firestore
      await _updateOrderPaymentStatus('Credit Card / Debit Card');

      // Show success dialog
      if (mounted) {
        await _showSuccessDialog('Credit Card / Debit Card');
      }
    } on StripeException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.error.message ?? 'Payment cancelled'),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Payment failed: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _showSuccessDialog(String paymentMethod) async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 40),
            SizedBox(width: 10),
            Text("Payment Successful"),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Your payment via $paymentMethod was processed successfully."),
            const SizedBox(height: 10),
            if (orderId != null)
              Text(
                "Order ID: $orderId",
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            const SizedBox(height: 10),
            const Text(
              "The shop will start printing your order shortly.",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close dialog
              Navigator.of(context).pop(); // Close payment screen
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/home',
                (route) => false,
              ); // Go to home
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4C75B1),
            ),
            child: const Text("Done", style: TextStyle(color: Colors.white)),
          )
        ],
      ),
    );
  }

  bool _validateForm() {
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your full name')),
      );
      return false;
    }

    if (_emailController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your email')),
      );
      return false;
    }

    if (_phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your phone number')),
      );
      return false;
    }

    if (_selectedPaymentMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a payment method')),
      );
      return false;
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Payment',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF4C75B1),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Order Summary Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF0F0F0),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF4C75B1), width: 2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Order Summary',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4C75B1),
                    ),
                  ),
                  const Divider(height: 20),
                  if (fileName != null) _buildSummaryRow('File:', fileName!),
                  if (copies != null) _buildSummaryRow('Copies:', '$copies'),
                  if (orderId != null) _buildSummaryRow('Order ID:', orderId!),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total Amount:',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Rs. ${orderAmount?.toStringAsFixed(2) ?? '0.00'}',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4C75B1),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Customer Details',
              style: TextStyle(
                color: Color(0xFF9370DB),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            _buildInputField('Full name', controller: _nameController),
            _buildInputField('Email', controller: _emailController),
            _buildInputField('Account#', controller: _accountController),
            _buildInputField('Phone number', controller: _phoneController),

            _buildPaymentMethodDropdown(),

            const SizedBox(height: 30),

            _isLoading
                ? const Column(
                    children: [
                      CircularProgressIndicator(
                        valueColor:
                            AlwaysStoppedAnimation<Color>(Color(0xFF4C75B1)),
                      ),
                      SizedBox(height: 10),
                      Text('Processing payment...'),
                    ],
                  )
                : ElevatedButton(
                    onPressed: () async {
                      if (!_validateForm()) return;

                      if (_selectedPaymentMethod ==
                          'Credit Card / Debit Card') {
                        // Process Stripe payment
                        await _processStripePayment();
                      } else {
                        // Other payment methods - update Firestore and show success
                        await _updateOrderPaymentStatus(
                            _selectedPaymentMethod!);
                        await _showSuccessDialog(_selectedPaymentMethod!);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4C75B1),
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 5,
                    ),
                    child: const Text(
                      'Confirm Payment',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(String label, {TextEditingController? controller}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 50,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black26),
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.symmetric(horizontal: 15),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodDropdown() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Payment Method',
            style: TextStyle(
              fontSize: 16,
              color: Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black26),
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: _selectedPaymentMethod,
                hint: const Text('Select payment method'),
                icon: const Icon(Icons.arrow_drop_down, color: Colors.black54),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedPaymentMethod = newValue;
                  });
                },
                items: _paymentMethods
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value, style: const TextStyle(fontSize: 16)),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _accountController.dispose();
    _phoneController.dispose();
    super.dispose();
  }
}
