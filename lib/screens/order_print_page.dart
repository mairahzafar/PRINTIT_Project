import 'package:flutter/material.dart';

class OrderPrintPage extends StatefulWidget {
  const OrderPrintPage({super.key});

  @override
  State<OrderPrintPage> createState() => _OrderPrintPageState();
}

class _OrderPrintPageState extends State<OrderPrintPage> {
  int copies = 12; // Example initial value
  String selectedPaperSize = 'A4';
  String selectedColorMode = 'B/W';
  String selectedPrintSide = 'Single';
  String selectedBinding = 'Spiral';

  // Constants for pricing (simple placeholder logic)
  final int pageCount = 12; // Assumed from _buildFileInfo
  final double basePagePrice = 0.25; // Base price per page
  final double a3ExtraCost = 0.50; // Extra cost per copy for A3
  final double colorExtraCost = 0.30; // Extra cost per copy for Color
  final double doubleSideExtraCost = 0.10; // Extra cost per copy for Double
  final double bindingFlatFee = 2.00; // Flat fee for binding per order

  // Function to calculate the total price
  double _calculateTotal() {
    // 1. Calculate the base printing cost per copy
    double costPerCopy = pageCount * basePagePrice;

    // 2. Add per-copy option costs
    if (selectedPaperSize == 'A3') costPerCopy += a3ExtraCost;
    if (selectedColorMode == 'Color') costPerCopy += colorExtraCost;
    if (selectedPrintSide == 'Double(Duplex)')
      costPerCopy += doubleSideExtraCost;

    // 3. Multiply by copies
    double totalPrintingCost = costPerCopy * copies;

    // 4. Add flat order fees (Binding)
    double total = totalPrintingCost + bindingFlatFee;

    return total;
  }

  // Helper function for the print option buttons
  Widget _buildOptionButton(
      String value, String currentValue, VoidCallback onTap) {
    final bool isSelected = value == currentValue;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF4C75B1) : Colors.white,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
              color: isSelected ? const Color(0xFF4C75B1) : Colors.black26),
        ),
        child: Text(
          value,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Upload & Print',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFFC7C7EB), // Light Purple App Bar
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // File Upload Area
                  _buildFileUploadArea(),
                  const SizedBox(height: 15),
                  // Uploaded File Info
                  _buildFileInfo(),
                  const SizedBox(height: 20),
                  // Printing Options
                  _buildPrintingOptions(),
                  const SizedBox(height: 20),
                  // Order Summary
                  _buildOrderSummary(),
                ],
              ),
            ),
          ),
          // Confirm Order Button
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: ElevatedButton(
              onPressed: () {
                // Show the specific confirmation message requested
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Order confirmed and sent to PrintIT'),
                    backgroundColor: Color(0xFF4C75B1),
                    duration: Duration(seconds: 3),
                  ),
                );

                // Navigate directly to the payment screen for the customer
                Navigator.pushNamed(context, '/payment');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4C75B1), // Dark Blue Button
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text(
                'Confirm Order',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFileUploadArea() {
    return DottedBorderContainer(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.cloud_upload_outlined,
                size: 40, color: Colors.grey),
            const Text('Drag & Drop or Choose File',
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4C75B1), // Blue Button
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5)),
              ),
              child: const Text('Browse File',
                  style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFileInfo() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black26),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('report_final.pdf',
              style: TextStyle(fontWeight: FontWeight.bold)),
          Text('12 pages • 12 MB', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildPrintingOptions() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black26),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Paper Size
          _buildOptionRow(
            title:
                'Paper Size (A4 is default, A3 +\$${a3ExtraCost.toStringAsFixed(2)}/copy):',
            options: [
              _buildOptionButton('A4', selectedPaperSize,
                  () => setState(() => selectedPaperSize = 'A4')),
              _buildOptionButton('A3', selectedPaperSize,
                  () => setState(() => selectedPaperSize = 'A3')),
            ],
          ),
          const Divider(height: 20),

          // Color Mode
          _buildOptionRow(
            title:
                'Color Mode (B/W is default, Color +\$${colorExtraCost.toStringAsFixed(2)}/copy):',
            options: [
              _buildOptionButton('B/W', selectedColorMode,
                  () => setState(() => selectedColorMode = 'B/W')),
              _buildOptionButton('Color', selectedColorMode,
                  () => setState(() => selectedColorMode = 'Color')),
            ],
          ),
          const Divider(height: 20),

          // Print Sides
          _buildOptionRow(
            title:
                'Print Sides (Single is default, Double +\$${doubleSideExtraCost.toStringAsFixed(2)}/copy):',
            options: [
              _buildOptionButton('Single', selectedPrintSide,
                  () => setState(() => selectedPrintSide = 'Single')),
              _buildOptionButton('Double(Duplex)', selectedPrintSide,
                  () => setState(() => selectedPrintSide = 'Double(Duplex)')),
            ],
          ),
          const Divider(height: 20),

          // Binding
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Binding (Flat Fee: \$${bindingFlatFee.toStringAsFixed(2)})',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              DropdownButton<String>(
                value: selectedBinding,
                onChanged: (String? newValue) {
                  setState(() {
                    selectedBinding = newValue!;
                  });
                },
                items: <String>['Spiral', 'Tape', 'Staple']
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
              ),
            ],
          ),
          const Divider(height: 20),

          // No. of Copies
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('No. of Copies',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black26),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove, size: 20),
                      onPressed: () =>
                          setState(() => copies = copies > 1 ? copies - 1 : 1),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text('$copies'),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add, size: 20),
                      onPressed: () => setState(() => copies = copies + 1),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOptionRow(
      {required String title, required List<Widget> options}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: options
              .map((widget) => Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: widget,
                  ))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildOrderSummary() {
    final double total = _calculateTotal();
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0), // Light Grey background for summary
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Order of Summary',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 10),
          _buildSummaryItem('Base Page Price (${pageCount} pages)',
              '\$${(pageCount * basePagePrice * copies).toStringAsFixed(2)}'),
          if (selectedPaperSize == 'A3')
            _buildSummaryItem('A3 Upgrade',
                '+\$${(a3ExtraCost * copies).toStringAsFixed(2)}'),
          if (selectedColorMode == 'Color')
            _buildSummaryItem('Color Printing',
                '+\$${(colorExtraCost * copies).toStringAsFixed(2)}'),
          if (selectedPrintSide == 'Double(Duplex)')
            _buildSummaryItem('Double Sided',
                '+\$${(doubleSideExtraCost * copies).toStringAsFixed(2)}'),
          _buildSummaryItem('Binding (${selectedBinding})',
              '\$${bindingFlatFee.toStringAsFixed(2)} (Flat)'),
          _buildSummaryItem('Copies', '$copies'),
          const Divider(),
          _buildSummaryItem('Total', '\$${total.toStringAsFixed(2)}',
              isTotal: true),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
                fontSize: isTotal ? 16 : 14,
              )),
          Text(value,
              style: TextStyle(
                fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
                fontSize: isTotal ? 16 : 14,
              )),
        ],
      ),
    );
  }
}

// Custom widget to draw the dotted border
class DottedBorderContainer extends StatelessWidget {
  final Widget child;

  const DottedBorderContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFE0E0FF), // Lighter Purple Background
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            border: Border.all(
              color: Colors.grey.shade600,
              width: 1,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}
