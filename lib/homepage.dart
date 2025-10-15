import 'package:flutter/material.dart';
import 'package:listview/detail.dart';
import 'package:listview/dress.dart';
import 'cart_page.dart';
import 'profile_page.dart';
import 'makeup_page.dart';
import 'bags_page.dart';
import 'shoes_page.dart';
import 'kids_page.dart';
import 'jewels_page.dart';

class CategoryGridPage extends StatefulWidget {
  const CategoryGridPage({Key? key}) : super(key: key);

  @override
  State<CategoryGridPage> createState() => _CategoryGridPageState();
}

class _CategoryGridPageState extends State<CategoryGridPage> with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  final List<Map<String, String>> categories = const [
    {"title": "Dress", "image": "assets/clothes.jpg"},
    {"title": "Kids", "image": "assets/kids.jpg"},
    {"title": "Jewels", "image": "assets/jewel.jpg"},
    {"title": "Shoes", "image": "assets/shoes.jpg"},
    {"title": "Bags", "image": "assets/bags.jpg"},
    {"title": "Makeup", "image": "assets/makeups.jpg"},
  ];

  final List<Map<String, dynamic>> featuredProducts = [
    {
      "name": "Summer Dress",
      "price": "\$49.99",
      "image": "assets/clothes.jpg",
      "rating": 4.5,
    },
    {
      "name": "Designer Bag",
      "price": "\$89.99",
      "image": "assets/bags.jpg",
      "rating": 4.8,
    },
    {
      "name": "Gold Necklace",
      "price": "\$129.99",
      "image": "assets/jewel.jpg",
      "rating": 4.7,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    if (index == 0) {
      // Home: stay on this page
    } else if (index == 1) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => CartPage()));
    } else if (index == 2) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilePage()));
    }
  }

  void _onCategoryTap(String title) {
    if (title == 'Dress') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => DressPage(title: 'Dress', image: 'assets/clothes.jpg')));
    } else if (title == 'Makeup') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => MakeupPage()));
    } else if (title == 'Bags') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => BagsPage()));
    } else if (title == 'Shoes') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => ShoesPage()));
    } else if (title == 'Kids') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => KidsPage()));
    } else if (title == 'Jewels') {
      Navigator.push(context, MaterialPageRoute(builder: (_) => JewelsPage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _isSearching
            ? TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: 'Search products...',
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.white70),
                ),
                style: const TextStyle(color: Colors.white),
                onChanged: (value) {
                  // Implement search filter if needed
                },
              )
            : const Text("Fashion Store"),
        backgroundColor: const Color.fromARGB(255, 209, 109, 159),
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                _isSearching = !_isSearching;
                if (!_isSearching) {
                  _searchController.clear();
                }
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Notifications coming soon!')),
              );
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Categories'),
            Tab(text: 'Featured'),
            Tab(text: 'New Arrivals'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Categories Tab
          Padding(
            padding: const EdgeInsets.all(12),
            child: GridView.builder(
              itemCount: categories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 3 / 2,
              ),
              itemBuilder: (context, index) {
                final category = categories[index];
                return GestureDetector(
                  onTap: () => _onCategoryTap(category['title']!),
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
                        Image.asset(
                          category['image']!,
                          height: 60,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.broken_image, size: 60),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          category['title']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Featured Products Tab
          ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: featuredProducts.length,
            itemBuilder: (context, index) {
              final product = featuredProducts[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: Image.asset(
                    product['image'] as String,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.broken_image),
                  ),
                  title: Text(product['name'] as String),
                  subtitle: Text(product['price'] as String),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      Text('${product['rating']}'),
                      IconButton(
                        icon: const Icon(Icons.add_shopping_cart),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${product['name']} added to cart'),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailPage(
                          product: {
                            'title': product['name'],
                            'image': product['image'],
                            'price': product['price'],
                            'rating': product['rating'],
                            'description': 'Experience the perfect blend of style and comfort with our ${product['name']}. Made with premium materials and expert craftsmanship.',
                            'sizes': ['S', 'M', 'L', 'XL'],
                            'colors': ['Red', 'Blue', 'Black', 'White'],
                            'reviews': [
                              {
                                'user': 'John Doe',
                                'rating': 4.5,
                                'comment': 'Great product, very satisfied!',
                                'date': '2024-03-15'
                              },
                              {
                                'user': 'Jane Smith',
                                'rating': 5.0,
                                'comment': 'Excellent quality and fit!',
                                'date': '2024-03-14'
                              }
                            ]
                          },
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),

          // New Arrivals Tab
          const Center(
            child: Text(
              'New Arrivals Coming Soon!',
              style: TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.pink,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Show message on web
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Camera not supported on web!')),
          );
        },
        tooltip: 'Virtual Try-On',
        child: const Icon(Icons.camera_alt),
        backgroundColor: Colors.pink,
      ),
    );
  }
}
