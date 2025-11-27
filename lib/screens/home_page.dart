import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 0,
      ),
      body: Column(
        children: [
          // Banner Section
          _buildBanner(context),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  // Icon Grid
                  _buildIconGrid(),
                  const SizedBox(height: 20),
                  // Category Grid
                  _buildCategoryGrid(),
                ],
              ),
            ),
          ),
          // Bottom Navigation Bar
          _buildBottomNavBar(),
        ],
      ),
    );
  }

  Widget _buildBanner(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: const BoxDecoration(
        color: Color(0xFF3B4A79),
        gradient: LinearGradient(
          colors: [Color(0xFF3B4A79), Color(0xFF6A6BB6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Print Your Documents Easily!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            'Fast, Affordable, Quality Printing',
            style: TextStyle(
              color: Color(0xFFD0D0FF),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 15),
          GestureDetector(
            onTap: () {
              // Navigate to the Shops screen to start an order
              Navigator.pushNamed(context, '/shops');
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  colors: [Color(0xFF2E63A7), Color(0xFF4C75B1)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                boxShadow: const [
                  BoxShadow(
                      color: Colors.black26,
                      offset: Offset(0, 4),
                      blurRadius: 4)
                ],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Upload Your File',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.file_upload_outlined,
                      color: Colors.white, size: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconGrid() {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 3,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      childAspectRatio: 1.2,
      children: const [
        _HomeIcon(icon: Icons.attach_money, text: 'Affordable'),
        _HomeIcon(icon: Icons.directions_walk, text: 'Easy Pickup'),
        _HomeIcon(icon: Icons.location_on, text: 'Location'),
      ],
    );
  }

  Widget _buildCategoryGrid() {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      childAspectRatio: 1.5,
      children: const [
        _HomeCategory(icon: Icons.assignment, text: 'Assignments'),
        _HomeCategory(icon: Icons.folder, text: 'Projects'),
        _HomeCategory(icon: Icons.photo, text: 'Posters'),
        _HomeCategory(icon: Icons.picture_as_pdf, text: 'Portfolios'),
        _HomeCategory(icon: Icons.note_alt, text: 'Notes'),
      ],
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.black12, width: 1)),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavBarItem(icon: Icons.home, text: 'Home', isSelected: true),
          _NavBarItem(icon: Icons.shopping_bag, text: 'Orders'),
          _NavBarItem(icon: Icons.person, text: 'Profile'),
          _NavBarItem(icon: Icons.help_outline, text: 'Help'),
        ],
      ),
    );
  }
}

class _HomeIcon extends StatelessWidget {
  final IconData icon;
  final String text;

  const _HomeIcon({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFC7C7EB), // Light Purple
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 28, color: const Color(0xFF3B4A79)),
          const SizedBox(height: 5),
          Text(
            text,
            style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF3B4A79),
                fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

class _HomeCategory extends StatelessWidget {
  final IconData icon;
  final String text;

  const _HomeCategory({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFC7C7EB), // Light Purple
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 35, color: const Color(0xFF3B4A79)),
          const SizedBox(height: 5),
          Text(
            text,
            style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF3B4A79),
                fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool isSelected;

  const _NavBarItem(
      {required this.icon, required this.text, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? const Color(0xFF3B4A79) : Colors.grey;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 24, color: color),
        Text(
          text,
          style: TextStyle(fontSize: 10, color: color),
        ),
      ],
    );
  }
}
