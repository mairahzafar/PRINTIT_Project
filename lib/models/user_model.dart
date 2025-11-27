enum UserType {
  customer,
  shopkeeper,
}

// Extension to convert enum to string and vice versa
extension UserTypeExtension on UserType {
  String get value {
    switch (this) {
      case UserType.customer:
        return 'customer';
      case UserType.shopkeeper:
        return 'shopkeeper';
    }
  }

  static UserType fromString(String value) {
    switch (value) {
      case 'customer':
        return UserType.customer;
      case 'shopkeeper':
        return UserType.shopkeeper;
      default:
        throw Exception('Invalid user type');
    }
  }
}
