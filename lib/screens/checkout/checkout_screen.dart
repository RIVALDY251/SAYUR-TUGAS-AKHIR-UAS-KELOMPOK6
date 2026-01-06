import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/cart_provider.dart';
import '../../core/theme/app_colors.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SectionTitle('Shipping Address'),
          const SizedBox(height: 8),
          _OutlinedBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _ReadonlyRow(label: 'Name', value: 'John Doe'),
                SizedBox(height: 8),
                _ReadonlyRow(label: 'Phone', value: '+62 812-xxxx-xxxx'),
                SizedBox(height: 8),
                _ReadonlyRow(label: 'Address', value: 'Jl. Contoh No. 123, Jakarta'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionTitle('Order Summary'),
          const SizedBox(height: 8),
          _OutlinedBox(
            child: Column(
              children: [
                ...cart.itemsById.values.map((item) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text('${item.product.name} x${item.quantity}',
                                maxLines: 1, overflow: TextOverflow.ellipsis),
                          ),
                          Text(_formatPrice(item.product.price * item.quantity)),
                        ],
                      ),
                    )),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total', style: TextStyle(fontWeight: FontWeight.w700)),
                    Text(
                      _formatPrice(cart.totalPrice),
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: cart.totalItems == 0
                  ? null
                  : () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Order placed!')),
                      );
                      context.read<CartProvider>().clear();
                      Navigator.of(context).pop();
                    },
              child: const Text('Place Order'),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text, style: Theme.of(context).textTheme.titleLarge);
  }
}

class _OutlinedBox extends StatelessWidget {
  final Widget child;
  const _OutlinedBox({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE5E7EB)),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: child,
    );
  }
}

class _ReadonlyRow extends StatelessWidget {
  final String label;
  final String value;
  const _ReadonlyRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 100, child: Text(label, style: const TextStyle(color: Colors.black54))),
        Expanded(child: Text(value)),
      ],
    );
  }
}

String _formatPrice(double value) {
  return 'Rp ${value.toStringAsFixed(2)}';
}


