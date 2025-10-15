import 'package:flutter/material.dart';
import 'order_tracking_page.dart';

class CheckoutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Placeholder order summary
    final List<Map<String, dynamic>> orderItems = [
      {
        'title': 'Summer Dress',
        'image': 'assets/clothes.jpg',
        'price': 49.99,
        'quantity': 1,
      },
      {
        'title': 'Designer Bag',
        'image': 'assets/bags.jpg',
        'price': 89.99,
        'quantity': 2,
      },
    ];

    double total = orderItems.fold(
      0,
      (sum, item) => sum + (item['price'] as double) * (item['quantity'] as int),
    );

    String address = '123 Main Street, City, Country';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: Colors.pink,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text('Order Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ...orderItems.map((item) {
            final String title = item['title'] ?? '';
            final String image = item['image'] ?? '';
            final double price = item['price'] ?? 0.0;
            final int quantity = item['quantity'] ?? 1;
            final double itemTotal = price * quantity;

            return ListTile(
              leading: Image.asset(image, width: 50, height: 50, fit: BoxFit.cover),
              title: Text(title),
              subtitle: Text('₹$price x $quantity'),
              trailing: Text('₹${itemTotal.toStringAsFixed(2)}'),
            );
          }).toList(),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.location_on, color: Colors.pink),
            title: const Text('Delivery Address'),
            subtitle: Text(address),
            trailing: TextButton(
              onPressed: () {
                // TODO: Navigate to set location page
              },
              child: const Text('Change'),
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.payment, color: Colors.pink),
            title: const Text('Payment Method'),
            subtitle: const Text('Razorpay (Demo)'),
            trailing: TextButton(
              onPressed: () {
                // TODO: Integrate Razorpay
              },
              child: const Text('Pay'),
            ),
          ),
          const Divider(),
          ListTile(
            title: const Text('Total', style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: Text('₹${total.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => OrderTrackingPage()));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.pink,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('Place Order'),
          ),
        ],
      ),
    );
  }
}
