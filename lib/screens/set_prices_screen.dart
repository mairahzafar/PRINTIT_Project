import 'package:flutter/material.dart';

// Convert to StatefulWidget to manage and update prices
class SetPricesScreen extends StatefulWidget {
  const SetPricesScreen({super.key});

  @override
  State<SetPricesScreen> createState() => _SetPricesScreenState();
}

class _SetPricesScreenState extends State<SetPricesScreen> {
  // Use state variables to manage prices
  double _printingPrice = 2.0;
  double _bwPrice = 1.0;
  double _colorPrice = 2.0;
  double _spiralBindingPrice = 2.0;
  double _tapeBindingPrice = 1.0;

  // Function to handle price changes
  void _updatePrice(String key, double delta) {
    setState(() {
      switch (key) {
        case 'printing':
          _printingPrice = (_printingPrice + delta).clamp(0.0, 99.0);
          break;
        case 'bw':
          _bwPrice = (_bwPrice + delta).clamp(0.0, 99.0);
          break;
        case 'color':
          _colorPrice = (_colorPrice + delta).clamp(0.0, 99.0);
          break;
        case 'spiral':
          _spiralBindingPrice = (_spiralBindingPrice + delta).clamp(0.0, 99.0);
          break;
        case 'tape':
          _tapeBindingPrice = (_tapeBindingPrice + delta).clamp(0.0, 99.0);
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Admin',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            const Text(
              'Set Prices',
              style: TextStyle(
                color: Color(0xFF9370DB), // Light Purple Title
                fontSize: 35,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),

            // Printing Price
            _buildPriceControl(
              'Printing price per page',
              'printing',
              _printingPrice,
              hasMinus: true,
            ),
            const SizedBox(height: 30),

            // Color Mode Pricing
            _buildColorModePrices(),
            const SizedBox(height: 30),

            // Binding Price
            const Text(
              'Binding Price',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            _buildPriceControl(
              'Spiral',
              'spiral',
              _spiralBindingPrice,
            ),
            const SizedBox(height: 20),
            _buildPriceControl(
              'Tape',
              'tape',
              _tapeBindingPrice,
            ),
            const SizedBox(height: 60),

            // Confirm Button
            ElevatedButton(
              onPressed: () {
                // In a real application, you would save these prices to Firestore/Database here.
                print('Prices confirmed and saved:');
                print('Printing: $_printingPrice');
                print('B/W: $_bwPrice, Color: $_colorPrice');
                print('Spiral: $_spiralBindingPrice, Tape: $_tapeBindingPrice');

                // Navigate back to Admin Dashboard
                Navigator.popUntil(
                    context, ModalRoute.withName('/admin_dashboard'));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4C75B1), // Dark Blue Button
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                elevation: 5,
              ),
              child: const Text(
                'Confirm',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget for price control buttons (Replaced $ with Rs)
  Widget _buildPriceControl(String label, String key, double priceValue,
      {bool hasMinus = false}) {
    // Format the price to show two decimal places only if necessary
    final String displayPrice = priceValue == priceValue.roundToDouble()
        ? priceValue.toInt().toString()
        : priceValue.toStringAsFixed(2);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 16)),
        Row(
          children: [
            // Minus Button
            if (hasMinus || key != 'printing')
              _buildPriceButton(Icons.remove,
                  priceValue > 0 ? () => _updatePrice(key, -1.0) : () {}),
            if (hasMinus || key != 'printing') const SizedBox(width: 5),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black38),
                borderRadius: BorderRadius.circular(5),
              ),
              // *** REPLACEMENT: Changed '\$$price' to 'Rs $displayPrice' ***
              child: Text('Rs $displayPrice',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 5),
            _buildPriceButton(Icons.add, () => _updatePrice(key, 1.0)),
          ],
        ),
      ],
    );
  }

  // Helper widget for Color Mode prices (Replaced $ with Rs and integrated state)
  Widget _buildColorModePrices() {
    // Price controls for B/W and Color are built explicitly here for layout
    final String bwDisplay = _bwPrice == _bwPrice.roundToDouble()
        ? _bwPrice.toInt().toString()
        : _bwPrice.toStringAsFixed(2);
    final String colorDisplay = _colorPrice == _colorPrice.roundToDouble()
        ? _colorPrice.toInt().toString()
        : _colorPrice.toStringAsFixed(2);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Color Mode',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // B/W Price Control
            Row(
              children: [
                const Text('B/W'),
                const SizedBox(width: 10),
                _buildPriceButton(Icons.remove,
                    _bwPrice > 0 ? () => _updatePrice('bw', -1.0) : () {}),
                const SizedBox(width: 5),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black38),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  // *** REPLACEMENT: Changed '\Rs1' to 'Rs $bwDisplay' ***
                  child: Text('Rs $bwDisplay',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 5),
                _buildPriceButton(Icons.add, () => _updatePrice('bw', 1.0)),
              ],
            ),
            // Color Price Control
            Row(
              children: [
                const Text('Color'),
                const SizedBox(width: 10),
                _buildPriceButton(
                    Icons.remove,
                    _colorPrice > 0
                        ? () => _updatePrice('color', -1.0)
                        : () {}),
                const SizedBox(width: 5),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black38),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  // *** REPLACEMENT: Changed '\Rs2' to 'Rs $colorDisplay' ***
                  child: Text('Rs $colorDisplay',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 5),
                _buildPriceButton(Icons.add, () => _updatePrice('color', 1.0)),
              ],
            ),
          ],
        ),
      ],
    );
  }

  // Helper widget for the +/- buttons
  Widget _buildPriceButton(IconData icon, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          border: Border.all(color: Colors.black38),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Icon(icon, size: 20, color: Colors.black87),
      ),
    );
  }
}
