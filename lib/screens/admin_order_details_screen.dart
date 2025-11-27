/*import 'package:flutter/material.dart';

class AdminOrderDetailsScreen extends StatelessWidget {
  // This screen now requires the orderId and the customerName
  final String orderId;
  final String customerName; // <-- NEW: To display the actual customer name

  const AdminOrderDetailsScreen({
    super.key,
    required this.orderId,
    required this.customerName, // <-- NEW REQUIRED PARAMETER
  });

  // Placeholder data simulating an order fetched from the database
  // Note: 'customerName' is removed from mock data as it is now passed in
  static const Map<String, dynamic> mockOrderDetails = {
    'fileName': 'file1_assignment.pdf',
    'pages': 12,
    'date': '14 Sep 2025',
    'paperSize': 'A4',
    'colorMode': 'B/W',
    'paperSide': 'Single',
    'binding': 'Spiral',
    'copies': 12,
    'totalPaid':
        8.35, // This value is still in USD internally but displayed as Rs.
  };

  void _confirmOrder(BuildContext context) {
    // Logic to update order status to 'Confirmed' in Firestore
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Order successfully marked as accepted!')),
    );
    Navigator.pop(context);
  }

  void _denyOrder(BuildContext context) {
    // Logic to update order status to 'Denied' in Firestore and notify customer
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Order Denied and customer notified.')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F7),
      appBar: AppBar(
        title: const Text('Order Details'),
        backgroundColor: const Color(0xFFC7C7EB),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Customer Name Block
            Text(
              // CHANGE: Using the dynamic customerName property
              'Order from: $customerName',
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3B4A79)),
            ),
            const SizedBox(height: 15),

            // File Details Block (Similar to customer view)
            _buildDetailBlock(
              children: [
                Text(
                  mockOrderDetails['fileName'],
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text('${mockOrderDetails['pages']} pages'),
                Text('Ordered: ${mockOrderDetails['date']}'),
              ],
              color: const Color(0xFFEBEBF5),
            ),
            const SizedBox(height: 20),

            // Print Specifications Block
            _buildDetailBlock(
              children: [
                _buildOrderSpec('Paper: A4', ''),
                _buildOrderSpec('Color: B/W', ''),
                _buildOrderSpec('Paper Side: Single', ''),
                _buildOrderSpec('Binding: Spiral', ''),
                _buildOrderSpec('Copies:', '${mockOrderDetails['copies']}'),
                const Divider(),
                _buildOrderSpec('Total Paid:',
                    'Rs. ${mockOrderDetails['totalPaid'].toStringAsFixed(2)}', // CHANGED to Rs.
                    isTotal: true),
              ],
              color: Colors.white,
            ),
            const SizedBox(height: 40),

            // Action Buttons for Admin

            // Confirm Button
            _buildGradientButton(
              text: 'Accept Order',
              onPressed: () => _confirmOrder(context),
              gradientColors: const [
                Color(0xFF4CAF50),
                Color(0xFF2E8B57)
              ], // Green
            ),
            const SizedBox(height: 15),

            // Deny Button
            _buildGradientButton(
              text: 'Deny Order',
              onPressed: () => _denyOrder(context),
              gradientColors: const [
                Color(0xFFF44336),
                Color(0xFFD32F2F)
              ], // Red
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailBlock(
      {required List<Widget> children, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget _buildOrderSpec(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 20 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? const Color(0xFF3B4A79) : Colors.black87,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 20 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? const Color(0xFF3B4A79) : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGradientButton({
    required String text,
    required VoidCallback onPressed,
    required List<Color> gradientColors,
  }) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: gradientColors[0].withOpacity(0.5),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}*/
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminOrderDetailsScreen extends StatefulWidget {
  final String orderId;
  final String customerName;

  const AdminOrderDetailsScreen({
    super.key,
    required this.orderId,
    required this.customerName,
  });

  @override
  State<AdminOrderDetailsScreen> createState() =>
      _AdminOrderDetailsScreenState();
}

class _AdminOrderDetailsScreenState extends State<AdminOrderDetailsScreen> {
  bool _isLoading = true;
  String? _error;
  Map<String, dynamic>? _orderDetails;

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    _fetchOrderDetails();
  }

  void _fetchOrderDetails() {
    _db.collection('orders').doc(widget.orderId).snapshots().listen(
      (snapshot) {
        if (!snapshot.exists) {
          setState(() {
            _error = 'Order not found.';
            _isLoading = false;
          });
        } else {
          final data = snapshot.data();
          if (mounted) {
            setState(() {
              _orderDetails = data;
              _isLoading = false;
            });
          }
        }
      },
      onError: (error) {
        if (mounted) {
          setState(() {
            _error = 'Failed to load order: $error';
            _isLoading = false;
          });
        }
      },
    );
  }

  void _confirmOrder() {
    if (_orderDetails != null) {
      _db.collection('orders').doc(widget.orderId).update({
        'status': 'accepted',
      }).then((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Order accepted!')),
        );
      });
    }
  }

  void _denyOrder() {
    if (_orderDetails != null) {
      _db.collection('orders').doc(widget.orderId).update({
        'status': 'rejected',
      }).then((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Order rejected!')),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F7),
      appBar: AppBar(
        title: const Text('Order Details'),
        backgroundColor: const Color(0xFFC7C7EB),
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Customer Name
                      Text(
                        'Order from: ${widget.customerName}',
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF3B4A79)),
                      ),
                      const SizedBox(height: 15),

                      // File Details
                      _buildDetailBlock(
                        color: const Color(0xFFEBEBF5),
                        children: [
                          Text(
                            _orderDetails!['fileName'] ?? 'Unknown File',
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text('${_orderDetails!['pageCount'] ?? 0} pages'),
                          Text(
                              'Ordered: ${_orderDetails!['createdAt'] != null ? (_orderDetails!['createdAt'] as Timestamp).toDate().toString().split(' ')[0] : 'N/A'}'),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Print Specs
                      _buildDetailBlock(
                        color: Colors.white,
                        children: [
                          _buildOrderSpec('Paper Size:',
                              _orderDetails!['paperSize'] ?? 'N/A'),
                          _buildOrderSpec('Color Mode:',
                              _orderDetails!['colorMode'] ?? 'N/A'),
                          _buildOrderSpec('Paper Side:',
                              _orderDetails!['paperSide'] ?? 'N/A'),
                          _buildOrderSpec(
                              'Binding:', _orderDetails!['binding'] ?? 'N/A'),
                          _buildOrderSpec(
                              'Copies:', '${_orderDetails!['copies'] ?? 0}'),
                          const Divider(),
                          _buildOrderSpec('Total Paid:',
                              'Rs ${_orderDetails!['totalPrice'] != null ? (_orderDetails!['totalPrice'] as num).toStringAsFixed(2) : '0.00'}',
                              isTotal: true),
                          const SizedBox(height: 6),
                          _buildOrderSpec(
                              'Status:', _orderDetails!['status'] ?? 'pending'),
                        ],
                      ),
                      const SizedBox(height: 30),

                      // Action Buttons
                      _buildGradientButton(
                        text: 'Accept Order',
                        onPressed: _confirmOrder,
                        gradientColors: const [
                          Color(0xFF4CAF50),
                          Color(0xFF2E8B57)
                        ],
                      ),
                      const SizedBox(height: 12),
                      _buildGradientButton(
                        text: 'Deny Order',
                        onPressed: _denyOrder,
                        gradientColors: const [
                          Color(0xFFF44336),
                          Color(0xFFD32F2F)
                        ],
                      ),
                    ],
                  ),
                ),
    );
  }

  Widget _buildDetailBlock(
      {required List<Widget> children, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget _buildOrderSpec(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontSize: isTotal ? 18 : 14,
                fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
                color: isTotal ? const Color(0xFF3B4A79) : Colors.black87,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? const Color(0xFF3B4A79) : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGradientButton({
    required String text,
    required VoidCallback onPressed,
    required List<Color> gradientColors,
  }) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: [
          BoxShadow(
            color: gradientColors[0].withOpacity(0.3),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(text,
            style: const TextStyle(color: Colors.white, fontSize: 16)),
      ),
    );
  }
}
