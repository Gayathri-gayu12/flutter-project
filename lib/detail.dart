import 'package:flutter/material.dart';
import 'cart_page.dart';
import 'checkout_page.dart';

class ProductDetailPage extends StatefulWidget {
  final Map<String, dynamic> product;

  const ProductDetailPage({Key? key, required this.product}) : super(key: key);

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  String? selectedSize;
  String? selectedColor;
  int quantity = 1;
  bool isWishlisted = false;

  @override
  Widget build(BuildContext context) {
    final List<String> images = (widget.product['images'] as List?)?.cast<String>() ?? [widget.product['image'] ?? 'assets/placeholder.png'];
    final List sizes = widget.product['sizes'] ?? [];
    final List colors = widget.product['colors'] ?? [];
    final List reviews = widget.product['reviews'] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product['title'] ?? 'Product'),
        actions: [
          IconButton(
            icon: Icon(isWishlisted ? Icons.favorite : Icons.favorite_border),
            onPressed: () => setState(() => isWishlisted = !isWishlisted),
          ),
          IconButton(
            icon: Icon(Icons.share),
            onPressed: () {},
          ),
        ],
        backgroundColor: Colors.pink,
      ),
      body: ListView(
        children: [
          // Image carousel
          SizedBox(
            height: 250,
            child: PageView.builder(
              itemCount: images.length,
              itemBuilder: (context, index) {
                return Image.asset(
                  images[index],
                  fit: BoxFit.cover,
                  width: double.infinity,
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        widget.product['title'] ?? '',
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber),
                        Text('${widget.product['rating'] ?? '0'}'),
                      ],
                    ),
                  ],
                ),
                Text(
                  widget.product['price'] ?? '',
                  style: const TextStyle(fontSize: 22, color: Colors.pink, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                if (sizes.isNotEmpty) ...[
                  const Text('Select Size', style: TextStyle(fontWeight: FontWeight.bold)),
                  Wrap(
                    spacing: 8,
                    children: sizes.map<Widget>((size) {
                      return ChoiceChip(
                        label: Text(size.toString()),
                        selected: selectedSize == size,
                        onSelected: (selected) {
                          setState(() {
                            selectedSize = selected ? size : null;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                ],
                if (colors.isNotEmpty) ...[
                  const Text('Select Color', style: TextStyle(fontWeight: FontWeight.bold)),
                  Wrap(
                    spacing: 8,
                    children: colors.map<Widget>((color) {
                      return ChoiceChip(
                        label: Text(color.toString()),
                        selected: selectedColor == color,
                        onSelected: (selected) {
                          setState(() {
                            selectedColor = selected ? color : null;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                ],
                Row(
                  children: [
                    const Text('Quantity', style: TextStyle(fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: Icon(Icons.remove),
                      onPressed: quantity > 1 ? () => setState(() => quantity--) : null,
                    ),
                    Text('$quantity'),
                    IconButton(
                      icon: Icon(Icons.add),
                      onPressed: () => setState(() => quantity++),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('Description', style: TextStyle(fontWeight: FontWeight.bold)),
                Text(widget.product['description'] ?? ''),
                const SizedBox(height: 16),
                const Text('Reviews', style: TextStyle(fontWeight: FontWeight.bold)),
                ...reviews.map<Widget>((review) {
                  return ListTile(
                    leading: Icon(Icons.person),
                    title: Text(review['user'] ?? ''),
                    subtitle: Text(review['comment'] ?? ''),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 16),
                        Text('${review['rating'] ?? ''}'),
                      ],
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => CartPage()));
                },
                child: const Text('Add to Cart'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => CheckoutPage()));
                },
                child: const Text('Buy Now'),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.pink),
                  foregroundColor: Colors.pink,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
