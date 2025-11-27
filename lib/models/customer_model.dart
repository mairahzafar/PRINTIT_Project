import 'package:cloud_firestore/cloud_firestore.dart';

class CustomerModel {
  final String id;
  final String fullName;
  final String email; // University cloud email only
  final String phoneNumber;
  final DateTime createdAt;

  CustomerModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.createdAt,
  });

  // Convert Firestore document to CustomerModel
  factory CustomerModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return CustomerModel(
      id: doc.id,
      fullName: data['fullName'] ?? '',
      email: data['email'] ?? '',
      phoneNumber: data['phoneNumber'] ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  // Convert CustomerModel to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // Validate if email is university cloud email
  static bool isUniversityEmail(String email) {
    // Example: check if email ends with @student.university.edu or your specific domain
    return email
        .endsWith('@cloud.neduet.edu.pk'); // Adjust to your university domain
  }
}
