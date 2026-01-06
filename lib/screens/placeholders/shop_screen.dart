import 'package:flutter/material.dart';
import '../../data/mock/products.dart';
import '../../screens/product/product_detail_screen.dart';
import '../../core/theme/app_colors.dart';
import 'package:provider/provider.dart';
import '../../providers/wishlist_provider.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  String _query = '';
  String _category = 'All';
  String _sort = 'Popular';
  double? _minPrice;
  double? _maxPrice;
  RangeValues? _priceRange;
  int _minRating = 0; // 0..5

  List<String> get _categories => const ['All', 'Vegetables', 'Fruits', 'Bakery', 'Dairy', 'Meat'];
  List<String> get _sorts => const ['Popular', 'Price: Low-High', 'Price: High-Low'];

  @override
  Widget build(BuildContext context) {
    _minPrice ??= kMockProducts.map((p) => p.price).reduce((a, b) => a < b ? a : b);
    _maxPrice ??= kMockProducts.map((p) => p.price).reduce((a, b) => a > b ? a : b);
    _priceRange ??= RangeValues(_minPrice!, _maxPrice!);

    final products = kMockProducts.where((p) {
      final matchesQuery = _query.isEmpty || p.name.toLowerCase().contains(_query.toLowerCase());
      final matchesCat = _category == 'All' || p.category.toLowerCase() == _category.toLowerCase();
      final inPrice = p.price >= _priceRange!.start && p.price <= _priceRange!.end;
      final meetsRating = p.rating >= _minRating;
      return matchesQuery && matchesCat && inPrice && meetsRating;
    }).toList()
      ..sort((a, b) {
        switch (_sort) {
          case 'Price: Low-High':
            return a.price.compareTo(b.price);
          case 'Price: High-Low':
            return b.price.compareTo(a.price);
          default:
            return 0;
        }
      });

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          title: TextField(
            decoration: const InputDecoration(
              hintText: 'Search products',
              border: InputBorder.none,
              isDense: true,
            ),
            onChanged: (v) => setState(() => _query = v),
          ),
        ),
        SliverToBoxAdapter(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                DropdownButton<String>(
                  value: _sort,
                  items: _sorts.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                  onChanged: (v) => setState(() => _sort = v ?? _sort),
                ),
                const SizedBox(width: 12),
                ..._categories.map((c) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(c),
                        selected: _category == c,
                        onSelected: (_) => setState(() => _category = c),
                      ),
                    )),
                const SizedBox(width: 12),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 18),
                    const SizedBox(width: 6),
                    DropdownButton<int>(
                      value: _minRating,
                      items: const [0, 3, 4, 5]
                          .map((r) => DropdownMenuItem(value: r, child: Text(r == 0 ? 'All ratings' : '$r+')))
                          .toList(),
                      onChanged: (v) => setState(() => _minRating = v ?? 0),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Price Range'),
                RangeSlider(
                  values: _priceRange!,
                  min: _minPrice!,
                  max: _maxPrice!,
                  divisions: 10,
                  activeColor: AppColors.primary,
                  labels: RangeLabels(
                    'Rp ${_priceRange!.start.toStringAsFixed(2)}',
                    'Rp ${_priceRange!.end.toStringAsFixed(2)}',
                  ),
                  onChanged: (v) => setState(() => _priceRange = v),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          sliver: SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.74,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              final wished = context.watch<WishlistProvider>().isFavorited(product.id);
              return InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ProductDetailScreen(product: product),
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Container(
                                  color: const Color(0xFFF3F4F6),
                                  child: product.images.isNotEmpty
                                      ? Image.network(
                                          product.images.first,
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                        )
                                      : const SizedBox.shrink(),
                                ),
                              ),
                              Positioned(
                                right: 6,
                                top: 6,
                                child: IconButton(
                                  onPressed: () => context.read<WishlistProvider>().toggle(product.id),
                                  icon: Icon(
                                    wished ? Icons.favorite : Icons.favorite_border,
                                    color: wished ? Colors.red : Colors.black54,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Text(product.unit, style: Theme.of(context).textTheme.bodyMedium),
                        const SizedBox(height: 4),
                        Text(
                          _formatPrice(product.price),
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  String _formatPrice(double value) {
    return 'Rp ${value.toStringAsFixed(2)}';
  }
}


