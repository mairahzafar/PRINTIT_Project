import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/customer_model.dart';
import '../models/shopkeeper_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get customer data
  Future<CustomerModel?> getCustomer(String customerId) async {
    try {
      DocumentSnapshot doc =
          await _firestore.collection('customers').doc(customerId).get();

      if (doc.exists) {
        return CustomerModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      print('Error getting customer: $e');
      return null;
    }
  }

  // Get shopkeeper data
  Future<ShopkeeperModel?> getShopkeeper(String shopkeeperId) async {
    try {
      DocumentSnapshot doc =
          await _firestore.collection('shopkeepers').doc(shopkeeperId).get();

      if (doc.exists) {
        return ShopkeeperModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      print('Error getting shopkeeper: $e');
      return null;
    }
  }

  // Update customer profile
  Future<bool> updateCustomer(
      String customerId, Map<String, dynamic> data) async {
    try {
      await _firestore.collection('customers').doc(customerId).update(data);
      return true;
    } catch (e) {
      print('Error updating customer: $e');
      return false;
    }
  }

  // Update shopkeeper profile
  Future<bool> updateShopkeeper(
      String shopkeeperId, Map<String, dynamic> data) async {
    try {
      await _firestore.collection('shopkeepers').doc(shopkeeperId).update(data);
      return true;
    } catch (e) {
      print('Error updating shopkeeper: $e');
      return false;
    }
  }

  // Get all shopkeepers (for customer to browse)
  Stream<List<ShopkeeperModel>> getAllShopkeepers() {
    return _firestore.collection('shopkeepers').snapshots().map((snapshot) =>
        snapshot.docs
            .map((doc) => ShopkeeperModel.fromFirestore(doc))
            .toList());
  }

  // Update Admin Profile
  Future<void> updateAdminProfile(
      String adminId, Map<String, dynamic> data) async {
    await _firestore.collection('admins').doc(adminId).update(data);
  }

  // Fetch Orders Stream
  Stream<QuerySnapshot> getOrdersStream() {
    return _firestore
        .collection('orders')
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  // Update Order Status
  Future<void> updateOrderStatus(String orderId, String status) async {
    await _firestore
        .collection('orders')
        .doc(orderId)
        .update({'status': status});
  }

  // Update Payment Status
  Future<void> updatePaymentStatus(String orderId, String paymentStatus) async {
    await _firestore
        .collection('orders')
        .doc(orderId)
        .update({'paymentStatus': paymentStatus});
  }

  // Send Notification
  Future<void> sendNotification(
      String userId, String title, String message) async {
    await _firestore.collection('notifications').add({
      'userId': userId,
      'title': title,
      'message': message,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}
