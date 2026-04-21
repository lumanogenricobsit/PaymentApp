import 'package:flutter/material.dart';
import 'checkout_page.dart';

/// Shows a single product with quantity controls and Buy Now button.
class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  int _quantity = 1;
  final double _price = 79.99;

  @override
  Widget build(BuildContext context) {
    final total = _price * _quantity;

    return Scaffold(
      appBar: AppBar(title: const Text('Shop')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Product image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                'data:image/jpeg;base64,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',
                height: 220,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 220,
                  color: Colors.grey[800],
                  child: const Icon(Icons.headphones, size: 80, color: Colors.white54),
                ),
              ),
            ),

            const SizedBox(height: 20),
            const Text('Wireless Headphones',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('₱${_price.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 20, color: Colors.greenAccent)),
            const SizedBox(height: 12),
            Text(
              'Premium noise-cancelling wireless headphones with 30-hour battery life.',
              style: TextStyle(fontSize: 14, color: Colors.grey[400]),
            ),

            const SizedBox(height: 24),

            // Quantity controls
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Minus button
                IconButton.filled(
                  onPressed: _quantity > 1
                      ? () => setState(() => _quantity--)
                      : null,
                  icon: const Icon(Icons.remove),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.grey[800],
                    disabledBackgroundColor: Colors.grey[900],
                  ),
                ),

                // Quantity display
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    '$_quantity',
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),

                // Plus button
                IconButton.filled(
                  onPressed: () => setState(() => _quantity++),
                  icon: const Icon(Icons.add),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Total
            Center(
              child: Text(
                'Total: ₱${total.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 16, color: Colors.white70),
              ),
            ),

            const Spacer(),

            // Buy Now button
            ElevatedButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CheckoutPage(
                    productName: 'Wireless Headphones',
                    price: _price,
                    quantity: _quantity,
                  ),
                ),
              ),
              icon: const Icon(Icons.shopping_cart),
              label: Text('Buy Now — ₱${total.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 16)),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}