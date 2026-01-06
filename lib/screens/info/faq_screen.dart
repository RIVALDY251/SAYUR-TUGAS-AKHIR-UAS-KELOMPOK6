import 'package:flutter/material.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final faqs = const [
      ['How do I order?', 'Browse products, add to cart, and checkout securely.'],
      ['Is delivery same-day?', 'Yes, for orders placed before 3 PM in select areas.'],
      ['Are products organic?', 'We source from trusted local organic farms whenever possible.'],
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('FAQ')),
      body: ListView.builder(
        itemCount: faqs.length,
        itemBuilder: (_, i) {
          final item = faqs[i];
          return ExpansionTile(
            title: Text(item[0]),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(item[1]),
              )
            ],
          );
        },
      ),
    );
  }
}


