import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
        backgroundColor: Colors.pink,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 48,
              backgroundColor: Colors.pink[100],
              child: Icon(Icons.person, size: 60, color: Colors.pink),
            ),
            SizedBox(height: 20),
            Text('John Doe', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('johndoe@email.com', style: TextStyle(fontSize: 16, color: Colors.grey[700])),
            SizedBox(height: 32),
            ListTile(
              leading: Icon(Icons.location_on, color: Colors.pink),
              title: Text('123 Main Street, City, Country'),
              subtitle: Text('Delivery Address'),
            ),
            ListTile(
              leading: Icon(Icons.phone, color: Colors.pink),
              title: Text('+91 9876543210'),
              subtitle: Text('Phone Number'),
            ),
            Spacer(),
            ElevatedButton.icon(
              onPressed: () {
                // TODO: Implement logout logic
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              icon: Icon(Icons.logout),
              label: Text('Logout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                minimumSize: Size(double.infinity, 48),
              ),
            ),
          ],
        ),
      ),
    );
  }
} 