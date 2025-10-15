import 'package:flutter/material.dart';
import 'detail.dart';

class ShoesPage extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {
      'title': 'Running Shoes',
      'image': 'assets/shoes.jpg',
      'price': '₹1,499',
      'rating': 4.7,
    },
    {
      'title': 'Sneakers',
      'image': 'assets/shoes.jpg',
      'price': '₹1,299',
      'rating': 4.6,
    },
    {
      'title': 'Formal Shoes',
      'image': 'assets/shoes.jpg',
      'price': '₹1,999',
      'rating': 4.8,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Shoes'),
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
                    'sizes': ['6', '7', '8', '9', '10'],
                    'colors': ['Black', 'White', 'Blue'],
                    'reviews': [
                      {'user': 'Rahul', 'rating': 5, 'comment': 'Super comfortable!', 'date': '2024-06-01'},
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