import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Us')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'We deliver fresh, organic groceries with care. Our mission is to make healthy food accessible and delightful for everyone.',
        ),
      ),
    );
  }
}


