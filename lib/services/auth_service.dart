// services/auth_service.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/customer_model.dart';
import '../models/shopkeeper_model.dart';
import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Stream of auth changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Customer Sign Up
  Future<String?> signUpCustomer({
    required String fullName,
    required String email,
    required String password,
    required String phoneNumber,
  }) async {
    try {
      // Validate university email
      if (!CustomerModel.isUniversityEmail(email)) {
        return 'Please use your university cloud email';
      }

      // Create user in Firebase Auth
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Create customer document in Firestore
      CustomerModel customer = CustomerModel(
        id: userCredential.user!.uid,
        fullName: fullName,
        email: email,
        phoneNumber: phoneNumber,
        createdAt: DateTime.now(),
      );

      await _firestore
          .collection('customers')
          .doc(userCredential.user!.uid)
          .set(customer.toFirestore());

      return null; // Success
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return 'The password is too weak';
      } else if (e.code == 'email-already-in-use') {
        return 'An account already exists for this email';
      }
      return e.message;
    } catch (e) {
      return 'An error occurred: $e';
    }
  }

  // Shopkeeper Sign Up (Basic Info)
  Future<String?> signUpShopkeeperBasic({
    required String fullName,
    required String email,
    required String password,
    required String phoneNumber,
  }) async {
    try {
      // Create user in Firebase Auth
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Store basic info temporarily (will be completed after shop details)
      await _firestore
          .collection('shopkeepers_temp')
          .doc(userCredential.user!.uid)
          .set({
        'fullName': fullName,
        'email': email,
        'phoneNumber': phoneNumber,
        'createdAt': Timestamp.now(),
      });

      return null; // Success - proceed to shop details page
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return 'The password is too weak';
      } else if (e.code == 'email-already-in-use') {
        return 'An account already exists for this email';
      }
      return e.message;
    } catch (e) {
      return 'An error occurred: $e';
    }
  }

  // Complete Shopkeeper Sign Up (Add Shop Details)
  Future<String?> completeShopkeeperSignUp({
    required String shopName,
    required String location,
    String? logoUrl,
  }) async {
    try {
      String uid = currentUser!.uid;

      // Get temporary data
      DocumentSnapshot tempDoc =
          await _firestore.collection('shopkeepers_temp').doc(uid).get();

      if (!tempDoc.exists) {
        return 'User data not found';
      }

      Map<String, dynamic> tempData = tempDoc.data() as Map<String, dynamic>;

      // Create complete shopkeeper document
      ShopkeeperModel shopkeeper = ShopkeeperModel(
        id: uid,
        fullName: tempData['fullName'],
        email: tempData['email'],
        phoneNumber: tempData['phoneNumber'],
        shopName: shopName,
        location: location,
        logoUrl: logoUrl,
        createdAt: (tempData['createdAt'] as Timestamp).toDate(),
      );

      // Save to main shopkeepers collection
      await _firestore
          .collection('shopkeepers')
          .doc(uid)
          .set(shopkeeper.toFirestore());

      // Delete temporary document
      await _firestore.collection('shopkeepers_temp').doc(uid).delete();

      return null; // Success
    } catch (e) {
      return 'An error occurred: $e';
    }
  }

  // Customer Login
  Future<String?> loginCustomer({
    required String email,
    required String password,
  }) async {
    try {
      // Validate university email
      if (!CustomerModel.isUniversityEmail(email)) {
        return 'Please use your university cloud email';
      }

      // Sign in
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Check if user exists in customers collection
      DocumentSnapshot customerDoc = await _firestore
          .collection('customers')
          .doc(userCredential.user!.uid)
          .get();

      if (!customerDoc.exists) {
        await _auth.signOut();
        return 'No customer account found with this email';
      }

      return null; // Success
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return 'No account found with this email';
      } else if (e.code == 'wrong-password') {
        return 'Incorrect password';
      }
      return e.message;
    } catch (e) {
      return 'An error occurred: $e';
    }
  }

  // Shopkeeper Login
  Future<String?> loginShopkeeper({
    required String email,
    required String password,
  }) async {
    try {
      // Sign in
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Check if user exists in shopkeepers collection
      DocumentSnapshot shopkeeperDoc = await _firestore
          .collection('shopkeepers')
          .doc(userCredential.user!.uid)
          .get();

      if (!shopkeeperDoc.exists) {
        await _auth.signOut();
        return 'No shopkeeper account found with this email';
      }

      return null; // Success
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return 'No account found with this email';
      } else if (e.code == 'wrong-password') {
        return 'Incorrect password';
      }
      return e.message;
    } catch (e) {
      return 'An error occurred: $e';
    }
  }

  // Sign Out
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Check user type
  Future<UserType?> getUserType() async {
    if (currentUser == null) return null;

    DocumentSnapshot customerDoc =
        await _firestore.collection('customers').doc(currentUser!.uid).get();

    if (customerDoc.exists) {
      return UserType.customer;
    }

    DocumentSnapshot shopkeeperDoc =
        await _firestore.collection('shopkeepers').doc(currentUser!.uid).get();

    if (shopkeeperDoc.exists) {
      return UserType.shopkeeper;
    }

    return null;
  }
}
