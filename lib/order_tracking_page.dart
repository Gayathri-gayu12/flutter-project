import 'package:flutter/material.dart';
import 'package:listview/homepage.dart';


class OrderTrackingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order Tracking'),
        backgroundColor: Colors.pink,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Order Status', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Stepper(
              currentStep: 1,
              physics: ClampingScrollPhysics(),
              controlsBuilder: (context, details) => SizedBox(),
              steps: [
                Step(title: Text('Order Placed'), content: SizedBox()),
                Step(title: Text('Shipped'), content: SizedBox()),
                Step(title: Text('Out for Delivery'), content: SizedBox()),
                Step(title: Text('Delivered'), content: SizedBox()),
              ],
            ),
            SizedBox(height: 24),
            Text('Delivery Location', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            Container(
              height: 180,
              width: double.infinity,
              color: Colors.grey[300],
              child: Center(child: Text('Map Placeholder')),
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => CategoryGridPage()),
                  (route) => false, // remove all previous routes
                );
              },
              child: Text('Back to Home'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                padding: EdgeInsets.symmetric(vertical: 16),
                minimumSize: Size(double.infinity, 48),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
