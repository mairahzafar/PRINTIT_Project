/*import 'package:flutter/material.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Admin dashboard',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFFC7C7EB), // Light Purple App Bar
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Section
            _buildWelcomeSection(),
            const SizedBox(height: 20),

            // Metrics Grid
            _buildMetricsGrid(),
            const SizedBox(height: 30),

            // Shop Management Buttons (Added for navigation)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(context, 'Create Shop',
                    Icons.store_mall_directory, '/create_shop'),
                _buildActionButton(
                    context, 'Set Prices', Icons.money, '/set_prices'),
              ],
            ),
            const SizedBox(height: 30),

            // Recent Jobs Section
            _buildRecentJobsSection(context), // Pass context here
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'PRINTIT ADMIN DASHBOARD',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Welcome back, Mairah',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFE0E0FF),
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Row(
            children: [
              Text('mairah@gmail.com', style: TextStyle(fontSize: 12)),
              SizedBox(width: 5),
              Icon(Icons.person_pin, color: Colors.blueGrey),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(
      BuildContext context, String text, IconData icon, String route) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.4,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
            color: const Color(0xFF4C75B1),
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [
              BoxShadow(
                  color: Colors.black26, offset: Offset(0, 4), blurRadius: 4)
            ]),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 30),
            const SizedBox(height: 5),
            Text(text,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricsGrid() {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      childAspectRatio: 1.8,
      children: const [
        _MetricCard(
            title: 'Total Prints',
            value: '12,543',
            change: '+12.5%',
            icon: Icons.description),
        _MetricCard(
            title: 'Revenue',
            value: '\Rs 8,245',
            change: '+8.2%',
            icon: Icons.monetization_on),
        _MetricCard(
            title: 'Active Users',
            value: '3,721',
            change: '+3.1%',
            icon: Icons.people),
        _MetricCard(
            title: 'Active Printers',
            value: '48',
            change: '-2.0%',
            icon: Icons.print),
      ],
    );
  }

  Widget _buildRecentJobsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recent Jobs',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFF9370DB),
                borderRadius: BorderRadius.circular(5),
              ),
              child:
                  const Text('View All', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
        const SizedBox(height: 15),
        // We now have the correct customer name ('name') for each job item
        const _JobItem(
            name: 'Mairah Zafar',
            file: 'CEP.pdf',
            details: '45p × 2',
            price: '\Rs 150',
            status: 'Completed',
            statusColor: Color(0xFFD8BFD8),
            orderId: 'ORDER_1001'),
        const _JobItem(
            name: 'Fizzah Zafar',
            file: 'Marketing_Presentation.pptx',
            details: '23p × 5',
            price: '\Rs 200',
            status: 'Printing',
            statusColor: Color(0xFFD8D8A0),
            orderId: 'ORDER_1002'),
        const _JobItem(
            name: 'Nameer Zafar',
            file: 'Contract_Agreement.docx',
            details: '8p × 1',
            price: '\Rs 400',
            status: 'Pending',
            statusColor: Color(0xFFA0D8D8),
            orderId: 'ORDER_1003'),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final String change;
  final IconData icon;

  const _MetricCard({
    required this.title,
    required this.value,
    required this.change,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8FF), // Ghost White background
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(color: Colors.grey)),
              Icon(icon, size: 20, color: Colors.blueGrey),
            ],
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text(
            change,
            style: TextStyle(
                color: change.startsWith('+') ? Colors.green : Colors.red,
                fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _JobItem extends StatelessWidget {
  final String name; // This is the customer name
  final String file;
  final String details;
  final String price;
  final String status;
  final Color statusColor;
  final String orderId;

  const _JobItem({
    required this.name,
    required this.file,
    required this.details,
    required this.price,
    required this.status,
    required this.statusColor,
    required this.orderId,
  });

  void _navigateToOrderDetails(BuildContext context) {
    // Pass both orderId and the customer 'name' in a Map as arguments
    Navigator.pushNamed(
      context,
      '/admin_order_details',
      arguments: {
        'orderId': orderId,
        'customerName': name, // Passing the customer name here
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Wrap the list item in InkWell to make it clickable
    return InkWell(
      onTap: () => _navigateToOrderDetails(context),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 15.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(file,
                      style:
                          const TextStyle(fontSize: 12, color: Colors.black54)),
                  Text(details,
                      style:
                          const TextStyle(fontSize: 12, color: Colors.black54)),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(status,
                      style: const TextStyle(
                          fontSize: 12, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 5),
                Text(price,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}*/
/*import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  // State to hold the real-time list of orders
  List<Map<String, dynamic>> _orders = [];
  StreamSubscription<QuerySnapshot>? _ordersSubscription;
  bool _isLoadingOrders = true;
  String _errorMessage = '';

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Metrics (can be calculated from real orders or kept static)
  int totalPrints = 0;
  double totalRevenue = 0.0;
  int activeUsers = 0;

  @override
  void initState() {
    super.initState();
    _startOrderSubscription();
  }

  @override
  void dispose() {
    _ordersSubscription?.cancel();
    super.dispose();
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
      case 'completed':
        return const Color(0xFFD8BFD8); // Light Purple/Thistle
      case 'printing':
        return const Color(0xFFD8D8A0); // Light Yellow/Khaki
      case 'pending':
        return const Color(0xFFA0D8D8); // Light Cyan
      case 'rejected':
        return const Color(0xFFFFB6C1); // Light Pink
      default:
        return Colors.grey.shade300;
    }
  }

  void _startOrderSubscription() {
    setState(() {
      _isLoadingOrders = true;
      _errorMessage = '';
    });

    // Listen to print_orders collection in real-time
    _ordersSubscription = _db
        .collection('print_orders')
        .orderBy('createdAt', descending: true)
        .limit(10)
        .snapshots()
        .listen(
      (snapshot) {
        final orders = snapshot.docs.map((doc) {
          final data = doc.data();
          return {
            'id': doc.id,
            'customerName': data['customerName'] ?? 'Customer N/A',
            'fileName': data['fileName'] ?? 'Untitled File',
            'pageCount': data['pageCount'] ?? 0,
            'copies': data['copies'] ?? 1,
            'totalPrice': data['totalPrice'] ?? 0.0,
            'status': data['status'] ?? 'pending',
            'createdAt': data['createdAt'],
          };
        }).toList();

        // Calculate metrics from real data
        int prints = 0;
        double revenue = 0.0;
        Set<String> users = {};

        for (var order in orders) {
          prints += (order['copies'] as int);
          revenue += (order['totalPrice'] as num).toDouble();
          if (order['customerName'] != 'Customer N/A') {
            users.add(order['customerName']);
          }
        }

        if (mounted) {
          setState(() {
            _orders = orders;
            totalPrints = prints;
            totalRevenue = revenue;
            activeUsers = users.length;
            _isLoadingOrders = false;
          });
        }
      },
      onError: (error) {
        print("Error fetching orders: $error");
        if (mounted) {
          setState(() {
            _errorMessage =
                'Error loading orders. Check Firestore rules or network connection.';
            _isLoadingOrders = false;
          });
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Admin Dashboard',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFFC7C7EB), // Light Purple App Bar
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Section
            _buildWelcomeSection(),
            const SizedBox(height: 20),

            // Metrics Grid (now using real data)
            _buildMetricsGrid(),
            const SizedBox(height: 30),

            // Shop Management Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(context, 'Create Shop',
                    Icons.store_mall_directory, '/create_shop'),
                _buildActionButton(
                    context, 'Set Prices', Icons.money, '/set_prices'),
              ],
            ),
            const SizedBox(height: 30),

            // Real-Time Recent Jobs Section
            _buildRecentJobsSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeSection() {
    final user = _auth.currentUser;
    final userEmail = user?.email ?? user?.uid ?? 'Admin';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'PRINTIT ADMIN DASHBOARD',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              'Welcome back, Admin',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFE0E0FF),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              Text(
                userEmail.length > 20
                    ? '${userEmail.substring(0, 20)}...'
                    : userEmail,
                style: const TextStyle(fontSize: 12),
              ),
              const SizedBox(width: 5),
              const Icon(Icons.person_pin, color: Colors.blueGrey),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(
      BuildContext context, String text, IconData icon, String route) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.4,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: const Color(0xFF4C75B1),
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              offset: Offset(0, 4),
              blurRadius: 4,
            )
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 30),
            const SizedBox(height: 5),
            Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricsGrid() {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      childAspectRatio: 1.8,
      children: [
        _MetricCard(
          title: 'Total Prints',
          value: totalPrints.toString(),
          change: '+12.5%',
          icon: Icons.description,
        ),
        _MetricCard(
          title: 'Revenue',
          value: 'Rs ${totalRevenue.toStringAsFixed(0)}',
          change: '+8.2%',
          icon: Icons.monetization_on,
        ),
        _MetricCard(
          title: 'Active Users',
          value: activeUsers.toString(),
          change: '+3.1%',
          icon: Icons.people,
        ),
        const _MetricCard(
          title: 'Active Printers',
          value: '48',
          change: '-2.0%',
          icon: Icons.print,
        ),
      ],
    );
  }

  Widget _buildRecentJobsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recent Jobs',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFF9370DB),
                borderRadius: BorderRadius.circular(5),
              ),
              child:
                  const Text('View All', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
        const SizedBox(height: 15),

        // Display Loading or Error State
        if (_isLoadingOrders)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF4C75B1)),
              ),
            ),
          )
        else if (_errorMessage.isNotEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 10),
                  Text(
                    _errorMessage,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: _startOrderSubscription,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4C75B1),
                    ),
                    child: const Text('Retry',
                        style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          )
        else if (_orders.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Icon(Icons.inbox_outlined, size: 64, color: Colors.grey),
                  SizedBox(height: 10),
                  Text(
                    'No orders yet!\nOrders will appear here in real-time.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ],
              ),
            ),
          )
        else
          // Display Real-Time Orders
          ..._orders.map((order) {
            return _JobItem(
              name: order['customerName'],
              file: order['fileName'],
              details: '${order['pageCount']}p × ${order['copies']}',
              price: 'Rs ${(order['totalPrice'] as num).toStringAsFixed(0)}',
              status: order['status'],
              statusColor: _getStatusColor(order['status']),
              orderId: order['id'],
            );
          }).toList(),
      ],
    );
  }
}

// --- Supporting Widgets (Metrics and Job Item) ---

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final String change;
  final IconData icon;

  const _MetricCard({
    required this.title,
    required this.value,
    required this.change,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8FF), // Ghost White background
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(icon, size: 20, color: Colors.blueGrey),
            ],
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text(
            change,
            style: TextStyle(
              color: change.startsWith('+') ? Colors.green : Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _JobItem extends StatelessWidget {
  final String name; // Customer name
  final String file;
  final String details;
  final String price;
  final String status;
  final Color statusColor;
  final String orderId;

  const _JobItem({
    required this.name,
    required this.file,
    required this.details,
    required this.price,
    required this.status,
    required this.statusColor,
    required this.orderId,
  });

  void _navigateToOrderDetails(BuildContext context) {
    // Navigate to the order details screen
    Navigator.pushNamed(
      context,
      '/admin_order_details',
      arguments: {
        'orderId': orderId,
        'customerName': name,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _navigateToOrderDetails(context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15.0),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    file,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black54,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    details,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    status.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  price,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.black38,
            ),
          ],
        ),
      ),
    );
  }
}*/
/*import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  List<Map<String, dynamic>> _orders = [];
  StreamSubscription<QuerySnapshot>? _ordersSubscription;
  bool _isLoadingOrders = true;
  String _errorMessage = '';

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  int totalPrints = 0;
  double totalRevenue = 0.0;
  int activeUsers = 0;

  @override
  void initState() {
    super.initState();
    _startOrderSubscription();
  }

  @override
  void dispose() {
    _ordersSubscription?.cancel();
    super.dispose();
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
      case 'completed':
        return const Color(0xFFD8BFD8);
      case 'printing':
        return const Color(0xFFD8D8A0);
      case 'pending':
        return const Color(0xFFA0D8D8);
      case 'rejected':
        return const Color(0xFFFFB6C1);
      default:
        return Colors.grey.shade300;
    }
  }

  void _startOrderSubscription() {
    setState(() {
      _isLoadingOrders = true;
      _errorMessage = '';
    });

    _ordersSubscription = _db
        .collection('print_orders')
        .orderBy('createdAt', descending: true)
        .limit(10)
        .snapshots()
        .listen(
      (snapshot) {
        final orders = snapshot.docs.map((doc) {
          final data = doc.data();
          return {
            'id': doc.id,
            'customerName': data['customerName'] ?? 'Customer N/A',
            'fileName': data['fileName'] ?? 'Untitled File',
            'pageCount': data['pageCount'] ?? 0,
            'copies': data['copies'] ?? 1,
            'totalPrice': data['totalPrice'] ?? 0.0,
            'status': data['status'] ?? 'pending',
            'createdAt': data['createdAt'],
          };
        }).toList();

        int prints = 0;
        double revenue = 0.0;
        Set<String> users = {};

        for (var order in orders) {
          prints += (order['copies'] as int);
          revenue += (order['totalPrice'] as num).toDouble();
          if (order['customerName'] != 'Customer N/A') {
            users.add(order['customerName']);
          }
        }

        if (mounted) {
          setState(() {
            _orders = orders;
            totalPrints = prints;
            totalRevenue = revenue;
            activeUsers = users.length;
            _isLoadingOrders = false;
          });
        }
      },
      onError: (error) {
        if (mounted) {
          setState(() {
            _errorMessage = 'Error loading orders.';
            _isLoadingOrders = false;
          });
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Admin Dashboard',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        backgroundColor: const Color(0xFFC7C7EB),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeSection(screenWidth),
            const SizedBox(height: 15),
            _buildMetricsGrid(),
            const SizedBox(height: 20),
            _buildActionButtons(),
            const SizedBox(height: 20),
            _buildRecentJobsSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeSection(double width) {
    final user = _auth.currentUser;
    final userEmail = user?.email ?? user?.uid ?? 'Admin';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'PRINTIT ADMIN',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              'Welcome back!',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFFE0E0FF),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Text(
                userEmail.length > 15
                    ? '${userEmail.substring(0, 15)}...'
                    : userEmail,
                style: const TextStyle(fontSize: 11),
              ),
              const SizedBox(width: 5),
              const Icon(Icons.person_pin, size: 18, color: Colors.blueGrey),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildActionButton('Create Shop', Icons.store, '/create_shop'),
        _buildActionButton('Set Prices', Icons.money, '/set_prices'),
      ],
    );
  }

  Widget _buildActionButton(String text, IconData icon, String route) {
    return Expanded(
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, route),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF4C75B1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Icon(icon, color: Colors.white, size: 22),
              const SizedBox(height: 4),
              Text(
                text,
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricsGrid() {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.55,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      children: [
        _MetricCard(title: 'Total Prints', value: '$totalPrints'),
        _MetricCard(
            title: 'Revenue', value: 'Rs ${totalRevenue.toStringAsFixed(0)}'),
        _MetricCard(title: 'Active Users', value: '$activeUsers'),
        const _MetricCard(title: 'Active Printers', value: '48'),
      ],
    );
  }

  Widget _buildRecentJobsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Jobs',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        if (_isLoadingOrders)
          const Center(child: CircularProgressIndicator())
        else if (_orders.isEmpty)
          const Center(
              child: Padding(
            padding: EdgeInsets.all(20.0),
            child:
                Text("No orders found", style: TextStyle(color: Colors.grey)),
          ))
        else
          ..._orders.map((order) {
            return _JobItem(
              name: order['customerName'],
              file: order['fileName'],
              details: '${order['pageCount']}p × ${order['copies']}',
              price: 'Rs ${(order['totalPrice'] as num).toStringAsFixed(0)}',
              status: order['status'],
              statusColor: _getStatusColor(order['status']),
              orderId: order['id'],
            );
          }).toList(),
      ],
    );
  }
}

// ---------------- METRIC CARD ----------------

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;

  const _MetricCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8FF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

// ---------------- JOB ITEM ----------------

class _JobItem extends StatelessWidget {
  final String name;
  final String file;
  final String details;
  final String price;
  final String status;
  final Color statusColor;
  final String orderId;

  const _JobItem({
    required this.name,
    required this.file,
    required this.details,
    required this.price,
    required this.status,
    required this.statusColor,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 3),
                Text(file,
                    style: const TextStyle(fontSize: 11, color: Colors.black54),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                Text(details,
                    style:
                        const TextStyle(fontSize: 11, color: Colors.black54)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                    color: statusColor, borderRadius: BorderRadius.circular(4)),
                child: Text(status.toUpperCase(),
                    style: const TextStyle(
                        fontSize: 9, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 6),
              Text(price,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 13)),
            ],
          )
        ],
      ),
    );
  }
}*/
/*import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  List<Map<String, dynamic>> _orders = [];
  StreamSubscription<QuerySnapshot>? _ordersSubscription;
  bool _isLoadingOrders = true;
  String _errorMessage = '';

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  int totalPrints = 0;
  double totalRevenue = 0.0;
  int activeUsers = 0;

  @override
  void initState() {
    super.initState();
    _startOrderSubscription();
  }

  @override
  void dispose() {
    _ordersSubscription?.cancel();
    super.dispose();
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
      case 'completed':
        return const Color(0xFFD8BFD8);
      case 'printing':
        return const Color(0xFFD8D8A0);
      case 'pending':
        return const Color(0xFFA0D8D8);
      case 'rejected':
        return const Color(0xFFFFB6C1);
      default:
        return Colors.grey.shade300;
    }
  }

  void _startOrderSubscription() {
    setState(() {
      _isLoadingOrders = true;
      _errorMessage = '';
    });

    _ordersSubscription = _db
        .collection('print_orders')
        .orderBy('createdAt', descending: true)
        .limit(10)
        .snapshots()
        .listen(
      (snapshot) {
        final orders = snapshot.docs.map((doc) {
          final data = doc.data();
          return {
            'id': doc.id,
            'customerName': data['customerName'] ?? 'Customer N/A',
            'fileName': data['fileName'] ?? 'Untitled File',
            'pageCount': data['pageCount'] ?? 0,
            'copies': data['copies'] ?? 1,
            'totalPrice': data['totalPrice'] ?? 0.0,
            'status': data['status'] ?? 'pending',
            'createdAt': data['createdAt'],
          };
        }).toList();

        int prints = 0;
        double revenue = 0.0;
        Set<String> users = {};

        for (var order in orders) {
          prints += (order['copies'] as int);
          revenue += (order['totalPrice'] as num).toDouble();
          if (order['customerName'] != 'Customer N/A') {
            users.add(order['customerName']);
          }
        }

        if (mounted) {
          setState(() {
            _orders = orders;
            totalPrints = prints;
            totalRevenue = revenue;
            activeUsers = users.length;
            _isLoadingOrders = false;
          });
        }
      },
      onError: (error) {
        if (mounted) {
          setState(() {
            _errorMessage = 'Error loading orders.';
            _isLoadingOrders = false;
          });
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Admin Dashboard',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        backgroundColor: const Color(0xFFC7C7EB),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeSection(screenWidth),
            const SizedBox(height: 15),
            _buildMetricsGrid(),
            const SizedBox(height: 20),
            _buildActionButtons(),
            const SizedBox(height: 20),
            _buildRecentJobsSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeSection(double width) {
    final user = _auth.currentUser;
    final userEmail = user?.email ?? user?.uid ?? 'Admin';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'PRINTIT ADMIN',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              'Welcome back!',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFFE0E0FF),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Text(
                userEmail.length > 15
                    ? '${userEmail.substring(0, 15)}...'
                    : userEmail,
                style: const TextStyle(fontSize: 11),
              ),
              const SizedBox(width: 5),
              const Icon(Icons.person_pin, size: 18, color: Colors.blueGrey),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildActionButton('Create Shop', Icons.store, '/create_shop'),
        _buildActionButton('Set Prices', Icons.money, '/set_prices'),
      ],
    );
  }

  Widget _buildActionButton(String text, IconData icon, String route) {
    return Expanded(
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, route),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF4C75B1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Icon(icon, color: Colors.white, size: 22),
              const SizedBox(height: 4),
              Text(
                text,
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricsGrid() {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.55,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      children: [
        _MetricCard(title: 'Total Prints', value: '$totalPrints'),
        _MetricCard(
            title: 'Revenue', value: 'Rs ${totalRevenue.toStringAsFixed(0)}'),
        _MetricCard(title: 'Active Users', value: '$activeUsers'),
        const _MetricCard(title: 'Active Printers', value: '48'),
      ],
    );
  }

  Widget _buildRecentJobsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Jobs',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        if (_isLoadingOrders)
          const Center(child: CircularProgressIndicator())
        else if (_orders.isEmpty)
          const Center(
              child: Padding(
            padding: EdgeInsets.all(20.0),
            child:
                Text("No orders found", style: TextStyle(color: Colors.grey)),
          ))
        else
          ..._orders.map((order) {
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrderDetailsPage(orderId: order['id']),
                  ),
                );
              },
              child: _JobItem(
                name: order['customerName'],
                file: order['fileName'],
                details: '${order['pageCount']}p × ${order['copies']}',
                price: 'Rs ${(order['totalPrice'] as num).toStringAsFixed(0)}',
                status: order['status'],
                statusColor: _getStatusColor(order['status']),
                orderId: order['id'],
              ),
            );
          }).toList(),
      ],
    );
  }
}

// ---------------- METRIC CARD ----------------

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;

  const _MetricCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8FF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

// ---------------- JOB ITEM ----------------

class _JobItem extends StatelessWidget {
  final String name;
  final String file;
  final String details;
  final String price;
  final String status;
  final Color statusColor;
  final String orderId;

  const _JobItem({
    required this.name,
    required this.file,
    required this.details,
    required this.price,
    required this.status,
    required this.statusColor,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 3),
                Text(file,
                    style: const TextStyle(fontSize: 11, color: Colors.black54),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                Text(details,
                    style:
                        const TextStyle(fontSize: 11, color: Colors.black54)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                    color: statusColor, borderRadius: BorderRadius.circular(4)),
                child: Text(status.toUpperCase(),
                    style: const TextStyle(
                        fontSize: 9, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 6),
              Text(price,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 13)),
            ],
          )
        ],
      ),
    );
  }
}*/
/*
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'admin_order_details_screen.dart'; // Make sure this import is correct

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  List<Map<String, dynamic>> _orders = [];
  StreamSubscription<QuerySnapshot>? _ordersSubscription;
  bool _isLoadingOrders = true;
  String _errorMessage = '';

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  int totalPrints = 0;
  double totalRevenue = 0.0;
  int activeUsers = 0;

  @override
  void initState() {
    super.initState();
    _startOrderSubscription();
  }

  @override
  void dispose() {
    _ordersSubscription?.cancel();
    super.dispose();
  }

  void _startOrderSubscription() {
    setState(() {
      _isLoadingOrders = true;
      _errorMessage = '';
    });

    _ordersSubscription = _db
        .collection('orders')
        .orderBy('createdAt', descending: true)
        .limit(10)
        .snapshots()
        .listen((snapshot) {
      final orders = snapshot.docs.map((doc) {
        final data = doc.data();
        return {
          'id': doc.id,
          'customerName': data['customerName'] ?? 'Customer N/A',
          'fileName': data['fileName'] ?? 'Untitled File',
          'pageCount': data['pageCount'] ?? 0,
          'copies': data['copies'] ?? 1,
          'totalPrice': data['totalPrice'] ?? 0.0,
          'status': data['status'] ?? 'pending',
          'createdAt': data['createdAt'],
        };
      }).toList();

      int prints = 0;
      double revenue = 0.0;
      Set<String> users = {};

      for (var order in orders) {
        prints += (order['copies'] as int);
        revenue += (order['totalPrice'] as num).toDouble();
        if (order['customerName'] != 'Customer N/A') {
          users.add(order['customerName']);
        }
      }

      if (mounted) {
        setState(() {
          _orders = orders;
          totalPrints = prints;
          totalRevenue = revenue;
          activeUsers = users.length;
          _isLoadingOrders = false;
        });
      }
    }, onError: (error) {
      if (mounted) {
        setState(() {
          _errorMessage = 'Error loading orders.';
          _isLoadingOrders = false;
        });
      }
    });
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
      case 'completed':
        return const Color(0xFFD8BFD8);
      case 'printing':
        return const Color(0xFFD8D8A0);
      case 'pending':
        return const Color(0xFFA0D8D8);
      case 'rejected':
        return const Color(0xFFFFB6C1);
      default:
        return Colors.grey.shade300;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Admin Dashboard',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        backgroundColor: const Color(0xFFC7C7EB),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeSection(screenWidth),
            const SizedBox(height: 15),
            _buildMetricsGrid(),
            const SizedBox(height: 20),
            _buildActionButtons(),
            const SizedBox(height: 20),
            _buildRecentJobsSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeSection(double width) {
    final user = _auth.currentUser;
    final userEmail = user?.email ?? user?.uid ?? 'Admin';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'PRINTIT ADMIN',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              'Welcome back!',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFFE0E0FF),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Text(
                userEmail.length > 15
                    ? '${userEmail.substring(0, 15)}...'
                    : userEmail,
                style: const TextStyle(fontSize: 11),
              ),
              const SizedBox(width: 5),
              const Icon(Icons.person_pin, size: 18, color: Colors.blueGrey),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildActionButton('Create Shop', Icons.store, '/create_shop'),
        _buildActionButton('Set Prices', Icons.money, '/set_prices'),
      ],
    );
  }

  Widget _buildActionButton(String text, IconData icon, String route) {
    return Expanded(
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, route),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF4C75B1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Icon(icon, color: Colors.white, size: 22),
              const SizedBox(height: 4),
              Text(
                text,
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricsGrid() {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.55,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      children: [
        _MetricCard(title: 'Total Prints', value: '$totalPrints'),
        _MetricCard(
            title: 'Revenue', value: 'Rs ${totalRevenue.toStringAsFixed(0)}'),
        _MetricCard(title: 'Active Users', value: '$activeUsers'),
        const _MetricCard(title: 'Active Printers', value: '48'),
      ],
    );
  }

  Widget _buildRecentJobsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Jobs',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        if (_isLoadingOrders)
          const Center(child: CircularProgressIndicator())
        else if (_orders.isEmpty)
          const Center(
              child: Padding(
            padding: EdgeInsets.all(20.0),
            child:
                Text("No orders found", style: TextStyle(color: Colors.grey)),
          ))
        else
          ..._orders.map((order) {
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AdminOrderDetailsScreen(
                      orderId: order['id'],
                      customerName: order['customerName'],
                    ),
                  ),
                );
              },
              child: _JobItem(
                name: order['customerName'],
                file: order['fileName'],
                details: '${order['pageCount']}p × ${order['copies']}',
                price: 'Rs ${(order['totalPrice'] as num).toStringAsFixed(0)}',
                status: order['status'],
                statusColor: _getStatusColor(order['status']),
                orderId: order['id'],
              ),
            );
          }).toList(),
      ],
    );
  }
}

// ---------------- METRIC CARD ----------------
class _MetricCard extends StatelessWidget {
  final String title;
  final String value;

  const _MetricCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8FF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

// ---------------- JOB ITEM ----------------
class _JobItem extends StatelessWidget {
  final String name;
  final String file;
  final String details;
  final String price;
  final String status;
  final Color statusColor;
  final String orderId;

  const _JobItem({
    required this.name,
    required this.file,
    required this.details,
    required this.price,
    required this.status,
    required this.statusColor,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 3),
                Text(file,
                    style: const TextStyle(fontSize: 11, color: Colors.black54),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                Text(details,
                    style:
                        const TextStyle(fontSize: 11, color: Colors.black54)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                    color: statusColor, borderRadius: BorderRadius.circular(4)),
                child: Text(status.toUpperCase(),
                    style: const TextStyle(
                        fontSize: 9, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 6),
              Text(price,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 13)),
            ],
          )
        ],
      ),
    );
  }
}*/
/*import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'admin_order_details_screen.dart'; // Make sure this import is correct

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  List<Map<String, dynamic>> _orders = [];
  StreamSubscription<QuerySnapshot>? _ordersSubscription;
  bool _isLoadingOrders = true;
  String _errorMessage = '';

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  int totalPrints = 0;
  double totalRevenue = 0.0;
  int activeUsers = 0;

  @override
  void initState() {
    super.initState();
    _startOrderSubscription();
  }

  @override
  void dispose() {
    _ordersSubscription?.cancel();
    super.dispose();
  }

  void _startOrderSubscription() {
    setState(() {
      _isLoadingOrders = true;
      _errorMessage = '';
    });

    _ordersSubscription = _db
        .collection('orders')
        .orderBy('orderDate', descending: true)
        .limit(10)
        .snapshots()
        .listen((snapshot) {
      final orders = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return {
          'id': doc.id,
          'customerName': data['clientName'] ?? 'Customer N/A',
          'fileName': data['fileName'] ?? 'Untitled File',
          'pagesAndCopies': data['pagesAndCopies'] ?? '1x1',
          'copies': data['copies'] ?? 1,
          'totalPrice': (data['amount'] ?? 0).toDouble(),
          'status': data['status'] ?? 'pending',
          'createdAt': data['orderDate'], // Timestamp
        };
      }).toList();

      int prints = 0;
      double revenue = 0.0;
      Set<String> users = {};

      for (var order in orders) {
        prints += (order['copies'] as int);
        revenue += (order['totalPrice'] as num).toDouble();
        if (order['customerName'] != 'Customer N/A') {
          users.add(order['customerName']);
        }
      }

      if (mounted) {
        setState(() {
          _orders = orders;
          totalPrints = prints;
          totalRevenue = revenue;
          activeUsers = users.length;
          _isLoadingOrders = false;
        });
      }
    }, onError: (error) {
      if (mounted) {
        setState(() {
          _errorMessage = 'Error loading orders.';
          _isLoadingOrders = false;
        });
      }
    });
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
      case 'completed':
        return const Color(0xFFD8BFD8);
      case 'printing':
        return const Color(0xFFD8D8A0);
      case 'pending':
        return const Color(0xFFA0D8D8);
      case 'rejected':
      case 'canceled':
        return const Color(0xFFFFB6C1);
      default:
        return Colors.grey.shade300;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Admin Dashboard',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        backgroundColor: const Color(0xFFC7C7EB),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeSection(screenWidth),
            const SizedBox(height: 15),
            _buildMetricsGrid(),
            const SizedBox(height: 20),
            _buildActionButtons(),
            const SizedBox(height: 20),
            _buildRecentJobsSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeSection(double width) {
    final user = _auth.currentUser;
    final userEmail = user?.email ?? user?.uid ?? 'Admin';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'PRINTIT ADMIN',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              'Welcome back!',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFFE0E0FF),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Text(
                userEmail.length > 15
                    ? '${userEmail.substring(0, 15)}...'
                    : userEmail,
                style: const TextStyle(fontSize: 11),
              ),
              const SizedBox(width: 5),
              const Icon(Icons.person_pin, size: 18, color: Colors.blueGrey),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildActionButton('Create Shop', Icons.store, '/create_shop'),
        _buildActionButton('Set Prices', Icons.money, '/set_prices'),
      ],
    );
  }

  Widget _buildActionButton(String text, IconData icon, String route) {
    return Expanded(
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, route),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF4C75B1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Icon(icon, color: Colors.white, size: 22),
              const SizedBox(height: 4),
              Text(
                text,
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricsGrid() {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.55,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      children: [
        _MetricCard(title: 'Total Prints', value: '$totalPrints'),
        _MetricCard(
            title: 'Revenue', value: 'Rs ${totalRevenue.toStringAsFixed(0)}'),
        _MetricCard(title: 'Active Users', value: '$activeUsers'),
        const _MetricCard(title: 'Active Printers', value: '48'),
      ],
    );
  }

  Widget _buildRecentJobsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Jobs',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        if (_isLoadingOrders)
          const Center(child: CircularProgressIndicator())
        else if (_orders.isEmpty)
          const Center(
              child: Padding(
            padding: EdgeInsets.all(20.0),
            child:
                Text("No orders found", style: TextStyle(color: Colors.grey)),
          ))
        else
          ..._orders.map((order) {
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AdminOrderDetailsScreen(
                      orderId: order['id'],
                      customerName: order['customerName'],
                    ),
                  ),
                );
              },
              child: _JobItem(
                name: order['customerName'],
                file: order['fileName'],
                details: '${order['pagesAndCopies']} × ${order['copies']}',
                price: 'Rs ${(order['totalPrice'] as num).toStringAsFixed(0)}',
                status: order['status'],
                statusColor: _getStatusColor(order['status']),
                orderId: order['id'],
              ),
            );
          }).toList(),
      ],
    );
  }
}

// ---------------- METRIC CARD ----------------
class _MetricCard extends StatelessWidget {
  final String title;
  final String value;

  const _MetricCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8FF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

// ---------------- JOB ITEM ----------------
class _JobItem extends StatelessWidget {
  final String name;
  final String file;
  final String details;
  final String price;
  final String status;
  final Color statusColor;
  final String orderId;

  const _JobItem({
    required this.name,
    required this.file,
    required this.details,
    required this.price,
    required this.status,
    required this.statusColor,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 3),
                Text(file,
                    style: const TextStyle(fontSize: 11, color: Colors.black54),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                Text(details,
                    style:
                        const TextStyle(fontSize: 11, color: Colors.black54)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                    color: statusColor, borderRadius: BorderRadius.circular(4)),
                child: Text(status.toUpperCase(),
                    style: const TextStyle(
                        fontSize: 9, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 6),
              Text(price,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 13)),
            ],
          )
        ],
      ),
    );
  }
}*/
import 'package:flutter/material.dart';
import 'admin_order_details_screen.dart'; // Make sure this import is correct

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  bool _isLoadingOrders = false;

  // Hardcoded orders for testing
  List<Map<String, dynamic>> _orders = [
    {
      'id': '1',
      'customerName': 'Mairah',
      'fileName': 'assignment1.docx',
      'pagesAndCopies': '2x10',
      'copies': 10,
      'totalPrice': 200.0,
      'status': 'Canceled',
    },
    {
      'id': '2',
      'customerName': 'Ali',
      'fileName': 'project.pdf',
      'pagesAndCopies': '5x2',
      'copies': 2,
      'totalPrice': 100.0,
      'status': 'Pending',
    },
    {
      'id': '3',
      'customerName': 'Sara',
      'fileName': 'notes.docx',
      'pagesAndCopies': '3x5',
      'copies': 5,
      'totalPrice': 150.0,
      'status': 'Completed',
    },
  ];

  int totalPrints = 0;
  double totalRevenue = 0.0;
  int activeUsers = 0;

  @override
  void initState() {
    super.initState();
    _calculateMetrics();
  }

  void _calculateMetrics() {
    int prints = 0;
    double revenue = 0.0;
    Set<String> users = {};

    for (var order in _orders) {
      prints += order['copies'] as int;
      revenue += order['totalPrice'] as double;
      users.add(order['customerName']);
    }

    setState(() {
      totalPrints = prints;
      totalRevenue = revenue;
      activeUsers = users.length;
    });
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
      case 'completed':
        return const Color(0xFFD8BFD8);
      case 'printing':
        return const Color(0xFFD8D8A0);
      case 'pending':
        return const Color(0xFFA0D8D8);
      case 'rejected':
      case 'canceled':
        return const Color(0xFFFFB6C1);
      default:
        return Colors.grey.shade300;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Admin Dashboard',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        backgroundColor: const Color(0xFFC7C7EB),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeSection(screenWidth),
            const SizedBox(height: 15),
            _buildMetricsGrid(),
            const SizedBox(height: 20),
            _buildRecentJobsSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeSection(double width) {
    return const Text(
      'PRINTIT ADMIN',
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildMetricsGrid() {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.55,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      children: [
        _MetricCard(title: 'Total Prints', value: '$totalPrints'),
        _MetricCard(
            title: 'Revenue', value: 'Rs ${totalRevenue.toStringAsFixed(0)}'),
        _MetricCard(title: 'Active Users', value: '$activeUsers'),
        const _MetricCard(title: 'Active Printers', value: '48'),
      ],
    );
  }

  Widget _buildRecentJobsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        const Text(
          'Recent Jobs',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ..._orders.map((order) {
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AdminOrderDetailsScreen(
                    orderId: order['id'],
                    customerName: order['customerName'],
                  ),
                ),
              );
            },
            child: _JobItem(
              name: order['customerName'],
              file: order['fileName'],
              details: '${order['pagesAndCopies']} × ${order['copies']}',
              price: 'Rs ${(order['totalPrice'] as double).toStringAsFixed(0)}',
              status: order['status'],
              statusColor: _getStatusColor(order['status']),
              orderId: order['id'],
            ),
          );
        }).toList(),
      ],
    );
  }
}

// ---------------- METRIC CARD ----------------
class _MetricCard extends StatelessWidget {
  final String title;
  final String value;

  const _MetricCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8FF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

// ---------------- JOB ITEM ----------------
class _JobItem extends StatelessWidget {
  final String name;
  final String file;
  final String details;
  final String price;
  final String status;
  final Color statusColor;
  final String orderId;

  const _JobItem({
    required this.name,
    required this.file,
    required this.details,
    required this.price,
    required this.status,
    required this.statusColor,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 3),
                Text(file,
                    style: const TextStyle(fontSize: 11, color: Colors.black54),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                Text(details,
                    style:
                        const TextStyle(fontSize: 11, color: Colors.black54)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                    color: statusColor, borderRadius: BorderRadius.circular(4)),
                child: Text(status.toUpperCase(),
                    style: const TextStyle(
                        fontSize: 9, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 6),
              Text(price,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 13)),
            ],
          )
        ],
      ),
    );
  }
}
