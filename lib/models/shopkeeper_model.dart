import 'package:cloud_firestore/cloud_firestore.dart';

class ShopkeeperModel {
  final String id;
  final String fullName;
  final String email; // Normal email allowed
  final String phoneNumber;
  final String shopName;
  final String location;
  final String? logoUrl; // Shop logo URL from Firebase Storage
  final DateTime createdAt;

  ShopkeeperModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.shopName,
    required this.location,
    this.logoUrl,
    required this.createdAt,
  });

  // Convert Firestore document to ShopkeeperModel
  factory ShopkeeperModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return ShopkeeperModel(
      id: doc.id,
      fullName: data['fullName'] ?? '',
      email: data['email'] ?? '',
      phoneNumber: data['phoneNumber'] ?? '',
      shopName: data['shopName'] ?? '',
      location: data['location'] ?? '',
      logoUrl: data['logoUrl'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  // Convert ShopkeeperModel to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'shopName': shopName,
      'location': location,
      'logoUrl': logoUrl,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}
