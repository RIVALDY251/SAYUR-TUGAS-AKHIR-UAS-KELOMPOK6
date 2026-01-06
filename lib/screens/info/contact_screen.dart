import 'package:flutter/material.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Phone: +62 812-xxxx-xxxx'),
            SizedBox(height: 8),
            Text('Email: hello@sayurmart.app'),
            SizedBox(height: 8),
            Text('Address: Jl. Contoh No. 123, Jakarta'),
          ],
        ),
      ),
    );
  }
}


