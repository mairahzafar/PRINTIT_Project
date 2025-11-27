import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'services/auth_service.dart';
import 'services/firestore_service.dart';
import 'models/user_model.dart';

class BackendTestApp extends StatelessWidget {
  const BackendTestApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PrintIt Backend Test',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const TestScreen(),
    );
  }
}

class TestScreen extends StatefulWidget {
  const TestScreen({Key? key}) : super(key: key);

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  final AuthService _authService = AuthService();
  final FirestoreService _firestoreService = FirestoreService();
  String _statusMessage = 'Ready to test';
  bool _isLoading = false;

  // CHANGE THIS TO YOUR UNIVERSITY EMAIL
  final String testCustomerEmail = 'test@cloud.neduet.edu.pk';
  final String testShopkeeperEmail = 'shop@gmail.com';
  final String testPassword = 'Test123456';

  void _updateStatus(String message) {
    setState(() {
      _statusMessage = message;
    });
    print('🔔 $message');
  }

  Future<void> _testCustomerSignup() async {
    setState(() => _isLoading = true);
    _updateStatus('Testing Customer Signup...');

    try {
      String? error = await _authService.signUpCustomer(
        fullName: 'Test Customer',
        email: testCustomerEmail,
        password: testPassword,
        phoneNumber: '03001234567',
      );

      if (error == null) {
        _updateStatus(
            '✅ Customer Signup SUCCESS! Check Firebase Console -> Firestore -> customers collection');
      } else {
        _updateStatus('❌ Customer Signup FAILED: $error');
      }
    } catch (e) {
      _updateStatus('❌ Exception: $e');
    }

    setState(() => _isLoading = false);
  }

  Future<void> _testCustomerLogin() async {
    setState(() => _isLoading = true);
    _updateStatus('Testing Customer Login...');

    try {
      String? error = await _authService.loginCustomer(
        email: testCustomerEmail,
        password: testPassword,
      );

      if (error == null) {
        _updateStatus(
            '✅ Customer Login SUCCESS! User ID: ${_authService.currentUser?.uid}');
      } else {
        _updateStatus('❌ Customer Login FAILED: $error');
      }
    } catch (e) {
      _updateStatus('❌ Exception: $e');
    }

    setState(() => _isLoading = false);
  }

  Future<void> _testShopkeeperSignupStep1() async {
    setState(() => _isLoading = true);
    _updateStatus('Testing Shopkeeper Signup Step 1...');

    try {
      String? error = await _authService.signUpShopkeeperBasic(
        fullName: 'Test Shopkeeper',
        email: testShopkeeperEmail,
        password: testPassword,
        phoneNumber: '03009876543',
      );

      if (error == null) {
        _updateStatus(
            '✅ Shopkeeper Step 1 SUCCESS! Check Firebase -> shopkeepers_temp collection');
        await Future.delayed(const Duration(seconds: 1));
        await _testShopkeeperSignupStep2();
      } else {
        _updateStatus('❌ Shopkeeper Step 1 FAILED: $error');
      }
    } catch (e) {
      _updateStatus('❌ Exception: $e');
    }

    setState(() => _isLoading = false);
  }

  Future<void> _testShopkeeperSignupStep2() async {
    _updateStatus('Testing Shopkeeper Signup Step 2...');

    try {
      String? error = await _authService.completeShopkeeperSignUp(
        shopName: 'Test Print Shop',
        location: 'NED University Campus',
        logoUrl: null,
      );

      if (error == null) {
        _updateStatus(
            '✅ Shopkeeper Complete Signup SUCCESS! Check Firebase -> shopkeepers collection');
      } else {
        _updateStatus('❌ Shopkeeper Step 2 FAILED: $error');
      }
    } catch (e) {
      _updateStatus('❌ Exception: $e');
    }
  }

  Future<void> _testShopkeeperLogin() async {
    setState(() => _isLoading = true);
    _updateStatus('Testing Shopkeeper Login...');

    try {
      String? error = await _authService.loginShopkeeper(
        email: testShopkeeperEmail,
        password: testPassword,
      );

      if (error == null) {
        _updateStatus(
            '✅ Shopkeeper Login SUCCESS! User ID: ${_authService.currentUser?.uid}');
      } else {
        _updateStatus('❌ Shopkeeper Login FAILED: $error');
      }
    } catch (e) {
      _updateStatus('❌ Exception: $e');
    }

    setState(() => _isLoading = false);
  }

  Future<void> _testGetUserType() async {
    setState(() => _isLoading = true);
    _updateStatus('Testing Get User Type...');

    try {
      UserType? userType = await _authService.getUserType();

      if (userType != null) {
        _updateStatus('✅ User Type: ${userType.value}');
      } else {
        _updateStatus('❌ No user logged in or user type not found');
      }
    } catch (e) {
      _updateStatus('❌ Exception: $e');
    }

    setState(() => _isLoading = false);
  }

  Future<void> _testGetCurrentUserData() async {
    setState(() => _isLoading = true);
    _updateStatus('Testing Get User Data...');

    try {
      if (_authService.currentUser == null) {
        _updateStatus('❌ No user logged in');
        setState(() => _isLoading = false);
        return;
      }

      UserType? userType = await _authService.getUserType();
      String uid = _authService.currentUser!.uid;

      if (userType == UserType.customer) {
        var customer = await _firestoreService.getCustomer(uid);
        if (customer != null) {
          _updateStatus(
              '✅ Customer Data: ${customer.fullName}, ${customer.email}');
        }
      } else if (userType == UserType.shopkeeper) {
        var shopkeeper = await _firestoreService.getShopkeeper(uid);
        if (shopkeeper != null) {
          _updateStatus(
              '✅ Shopkeeper Data: ${shopkeeper.fullName}, Shop: ${shopkeeper.shopName}');
        }
      }
    } catch (e) {
      _updateStatus('❌ Exception: $e');
    }

    setState(() => _isLoading = false);
  }

  Future<void> _testLogout() async {
    setState(() => _isLoading = true);
    _updateStatus('Testing Logout...');

    try {
      await _authService.signOut();
      _updateStatus('✅ Logout SUCCESS!');
    } catch (e) {
      _updateStatus('❌ Exception: $e');
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PrintIt Backend Test'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _statusMessage,
                style: const TextStyle(fontSize: 14),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            if (_isLoading)
              const Center(child: CircularProgressIndicator())
            else
              Expanded(
                child: ListView(
                  children: [
                    const Text(
                      'Customer Tests',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: _testCustomerSignup,
                      child: const Text('1. Test Customer Signup'),
                    ),
                    ElevatedButton(
                      onPressed: _testCustomerLogin,
                      child: const Text('2. Test Customer Login'),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Shopkeeper Tests',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: _testShopkeeperSignupStep1,
                      child:
                          const Text('3. Test Shopkeeper Signup (Both Steps)'),
                    ),
                    ElevatedButton(
                      onPressed: _testShopkeeperLogin,
                      child: const Text('4. Test Shopkeeper Login'),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'General Tests',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: _testGetUserType,
                      child: const Text('5. Test Get User Type'),
                    ),
                    ElevatedButton(
                      onPressed: _testGetCurrentUserData,
                      child: const Text('6. Test Get Current User Data'),
                    ),
                    ElevatedButton(
                      onPressed: _testLogout,
                      style:
                          ElevatedButton.styleFrom(backgroundColor: Colors.red),
                      child: const Text('7. Test Logout'),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '📋 How to verify:\n'
                '1. Open Firebase Console\n'
                '2. Go to Firestore Database\n'
                '3. Check "customers" and "shopkeepers" collections\n'
                '4. Go to Authentication to see registered users',
                style: TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
