import 'package:flutter/material.dart';

class ShopsScreen extends StatelessWidget {
  const ShopsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F7),
      appBar: AppBar(
        title: const Text(
          'Printing Shops',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF9370DB), // Light Purple App Bar
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            const Text(
              'Shops',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 5),
            const Text(
              'Select Shop',
              style: TextStyle(
                color: Color(0xFF9370DB), // Light Purple Title
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),

            // Shop List
            _buildShopItem(context, 'Shop 1'),
            const SizedBox(height: 25),
            _buildShopItem(context, 'Shop 2'),
            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  Widget _buildShopItem(BuildContext context, String name) {
    return GestureDetector(
      onTap: () {
        // Select Shop and proceed to order configuration
        Navigator.pushNamed(context, '/order_print');
      },
      child: Container(
        height: 60,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black26),
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 5,
              offset: Offset(0, 3),
            )
          ],
        ),
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Text(
          name,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
