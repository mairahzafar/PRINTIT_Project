// services/storage_service.dart
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Upload shop logo
  Future<String?> uploadShopLogo({
    required File logoFile,
    required String shopkeeperId,
  }) async {
    try {
      String fileName =
          'shop_logos/$shopkeeperId/${DateTime.now().millisecondsSinceEpoch}.jpg';

      Reference ref = _storage.ref().child(fileName);
      UploadTask uploadTask = ref.putFile(logoFile);

      TaskSnapshot snapshot = await uploadTask;
      String downloadUrl = await snapshot.ref.getDownloadURL();

      return downloadUrl;
    } catch (e) {
      print('Error uploading logo: $e');
      return null;
    }
  }

  // Delete shop logo
  Future<void> deleteShopLogo(String logoUrl) async {
    try {
      Reference ref = _storage.refFromURL(logoUrl);
      await ref.delete();
    } catch (e) {
      print('Error deleting logo: $e');
    }
  }
}
