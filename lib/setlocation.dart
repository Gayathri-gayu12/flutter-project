import 'package:flutter/material.dart';

class SetLocationPage extends StatelessWidget {
  const SetLocationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController _searchController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Enter Your Location'),
        backgroundColor: Color.fromARGB(255, 209, 109, 159),
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      backgroundColor: Colors.white,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 241, 182, 232),
              Colors.white,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔍 Search Bar
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search for a location',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () => _searchController.clear(),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // 📍 Use current location
              GestureDetector(
                onTap: () {
                  // TODO: Implement current location logic
                  print("Using current location...");
                },
                child: Row(
                  children: const [
                    Icon(Icons.my_location, color: Colors.black),
                    SizedBox(width: 10),
                    Text(
                      "Use my current location",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              const Text(
                'SEARCH RESULT',
                style: TextStyle(color: Colors.black),
              ),
              const SizedBox(height: 10),

              // 🗺️ Location Option
              ListTile(
                leading: const Icon(Icons.location_on, color: Colors.black),
                title: const Text('Golden Avenue'),
                subtitle: const Text('8502 Preston Rd. Ingleside, TX'),
                onTap: () {
                  // TODO: Set location and navigate
                  print("Location set to Golden Avenue");
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
