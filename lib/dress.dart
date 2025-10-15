import 'package:flutter/material.dart';
import 'package:listview/detail.dart';
import 'detail.dart';

class DressPage extends StatefulWidget {
  final String title;
  final String image;

  const DressPage({
    Key? key,
    required this.title,
    required this.image,
  }) : super(key: key);

  @override
  State<DressPage> createState() => _DressPageState();
}

class _DressPageState extends State<DressPage> {
  String selectedCategory = 'All';

  final List<String> categories = [
    'All', 'Men', 'Women', 'Top', 'Shirt', 'Jeans', 'Hoodie'
  ];

  final List<Map<String, dynamic>> products = [
    {
      "title": "Brown Jacket",
      "price": "\$83.97",
      "rating": 4.9,
      "category": "Women",
      "image": "assets/jacket1.jpg"
    },
    {
      "title": "Brown Suite",
      "price": "\$120.00",
      "rating": 5.0,
      "category": "Men",
      "image": "assets/suite.jpg"
    },
    {
      "title": "Brown Top",
      "price": "\$83.97",
      "rating": 4.9,
      "category": "Top",
      "image": "assets/top.jpg"
    },
    {
      "title": "Yellow Shirt",
      "price": "\$120.00",
      "rating": 5.0,
      "category": "Shirt",
      "image": "assets/shirt.jpg"
    },
    {
      "title": "Denim Jeans",
      "price": "\$120.00",
      "rating": 5.0,
      "category": "Jeans",
      "image": "assets/jeans.jpg"
    },
    {
      "title": "Hooded Jacket",
      "price": "\$120.00",
      "rating": 5.0,
      "category": "Hoodie",
      "image": "assets/jacket2.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredProducts = selectedCategory == 'All'
        ? products
        : products
            .where((p) => p['category'].toString().toLowerCase() ==
                selectedCategory.toLowerCase())
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.title} Collection"),
        backgroundColor: const Color.fromARGB(255, 209, 109, 159),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: categories.map((cat) {
                bool isSelected = cat == selectedCategory;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() => selectedCategory = cat);
                    },
                    selectedColor: Colors.pink.shade200,
                    backgroundColor: Colors.grey.shade200,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredProducts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final product = filteredProducts[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailPage(product: product),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 6,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(12)),
                              child: Image.asset(
                                product['image'],
                                height: 140,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const Positioned(
                              top: 8,
                              right: 8,
                              child: Icon(Icons.favorite_border,
                                  color: Colors.white),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product['title'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                product['price'],
                                style: const TextStyle(
                                  color: Colors.black54,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(Icons.star,
                                      color: Colors.amber, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    product['rating'].toString(),
                                    style: const TextStyle(fontSize: 14),
                                  )
                                ],
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
