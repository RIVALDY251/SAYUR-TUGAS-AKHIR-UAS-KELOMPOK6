import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/product.dart';
import 'package:provider/provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/wishlist_provider.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _qty = 1;
  

  void _inc() => setState(() => _qty++);
  void _dec() => setState(() {
    if (_qty > 1) _qty--;
  });

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final wished = context.watch<WishlistProvider>().isFavorited(product.id);

    Widget buildImage(String src) {
      if (src.startsWith('http')) {
        return Image.network(src, fit: BoxFit.cover, width: double.infinity);
      }
      return Image.asset(src, fit: BoxFit.cover, width: double.infinity);
    }

    final imageSrc = product.images.isNotEmpty ? product.images.first : '';

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 260,
            backgroundColor: Colors.transparent,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('Details'),
              centerTitle: true,
              background: Stack(
                fit: StackFit.expand,
                children: [
                  imageSrc.isNotEmpty ? buildImage(imageSrc) : Container(color: Colors.grey[300]),
                  // ignore: deprecated_member_use
                  Container(color: Colors.black.withOpacity(0.25)),
                ],
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(wished ? Icons.favorite : Icons.favorite_border, color: wished ? Colors.red : Colors.white),
                onPressed: () => context.read<WishlistProvider>().toggle(product.id),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Container(
              transform: Matrix4.translationValues(0.0, -40.0, 0.0),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 36, 24, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                const SizedBox(height: 6),
                                Text(product.unit, style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 12)),
                              ],
                            ),
                          ),
                          Text(_formatPrice(product.price), style: const TextStyle(color: AppColors.primary, fontSize: 18, fontWeight: FontWeight.w700)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Divider(),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: const [Text('+A', style: TextStyle(fontWeight: FontWeight.bold)), SizedBox(height:4), Text('Vitamin', style: TextStyle(fontSize:12))],
                          ),
                          Column(
                            children: const [Text('g 45', style: TextStyle(fontWeight: FontWeight.bold)), SizedBox(height:4), Text('Carbs', style: TextStyle(fontSize:12))],
                          ),
                          Column(
                            children: const [Text('g 160', style: TextStyle(fontWeight: FontWeight.bold)), SizedBox(height:4), Text('Protein', style: TextStyle(fontSize:12))],
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      const Text('Description', style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(product.description, style: const TextStyle(color: Color(0xFF6B7280))),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          IconButton(onPressed: _dec, icon: const Icon(Icons.remove_circle_outline)),
                          Text('$_qty'),
                          IconButton(onPressed: _inc, icon: const Icon(Icons.add_circle_outline)),
                          const Spacer(),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12)),
                            onPressed: () {
                              for (int i = 0; i < _qty; i++) {
                                context.read<CartProvider>().add(product);
                              }
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added $_qty to cart')));
                            },
                            child: const Text('Add to Cart'),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverFillRemaining(child: Container()),
        ],
      ),
    );
  }

  String _formatPrice(double value) {
    return 'Rp ${value.toStringAsFixed(2)}';
  }
}
