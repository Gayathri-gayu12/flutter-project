import 'package:flutter/material.dart';
import 'detail.dart';

class BagsPage extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {
      'title': 'Leather Handbag',
      'image': 'assets/bags.jpg',
      'price': '₹1,299',
      'rating': 4.8,
    },
    {
      'title': 'Travel Backpack',
      'image': 'assets/bags.jpg',
      'price': '₹999',
      'rating': 4.6,
    },
    {
      'title': 'Sling Bag',
      'image': 'assets/bags.jpg',
      'price': '₹799',
      'rating': 4.5,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bags'),
        backgroundColor: Colors.pink,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (context, index) {
          final product = products[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailPage(product: {
                    ...product,
                    'sizes': ['Small', 'Medium', 'Large'],
                    'colors': ['Black', 'Brown', 'Tan'],
                    'reviews': [
                      {'user': 'Priya', 'rating': 5, 'comment': 'Very stylish!', 'date': '2024-06-01'},
                    ],
                  }),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 6,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(product['image'], height: 100, fit: BoxFit.cover, errorBuilder: (c,e,s)=>Icon(Icons.broken_image)),
                  SizedBox(height: 10),
                  Text(product['title'], style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text(product['price'], style: TextStyle(color: Colors.pink)),
                  SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      Text('${product['rating']}'),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
} 