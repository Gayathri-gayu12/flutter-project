import 'package:flutter/material.dart';

class VerificationInfoPage extends StatelessWidget {
  final String email;
  VerificationInfoPage({required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Email Verification'),
        backgroundColor: Color.fromARGB(255, 209, 109, 159),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.email, size: 80, color: Color.fromARGB(255, 209, 109, 159)),
              SizedBox(height: 24),
              Text(
                'A verification email has been sent to $email.\n\nPlease check your inbox and verify your email before logging in.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
