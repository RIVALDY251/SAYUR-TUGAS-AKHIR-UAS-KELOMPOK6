import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  bool isGridView = true; // Track view mode - grid view is default

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, size: 24),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  const Text(
                    'Search',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111827),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_forward, size: 24),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),
            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: '...Find food here',
                    hintStyle: const TextStyle(
                      color: Color(0xFF9CA3AF),
                      fontSize: 14,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    suffixIcon: const Icon(
                      Icons.search,
                      color: Color(0xFF9CA3AF),
                      size: 20,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // View Toggle and Results Count
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: isGridView
                              ? AppColors.primary
                              : Colors.transparent,
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.grid_view,
                            size: 20,
                            color: isGridView ? Colors.white : Colors.grey,
                          ),
                          onPressed: () {
                            setState(() {
                              isGridView = true;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: Icon(
                          Icons.list,
                          size: 20,
                          color: isGridView ? Colors.grey : AppColors.primary,
                        ),
                        onPressed: () {
                          setState(() {
                            isGridView = false;
                          });
                        },
                      ),
                    ],
                  ),
                  const Text(
                    'Food found 96',
                    style: TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Food List or Grid View
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: isGridView
                    ? GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 12,
                              childAspectRatio: 0.75,
                            ),
                        itemCount: 4,
                        itemBuilder: (context, index) {
                          final items = [
                            {
                              'name': 'Fresh Green Fruits Juice Combo',
                              'originalPrice': 12.4,
                              'discountedPrice': 9.2,
                              'image': 'assets/images/product_juice_combo.png',
                            },
                            {
                              'name': 'Avocado Salad With Yoghurt',
                              'originalPrice': 9.9,
                              'discountedPrice': 5.8,
                              'image':
                                  'assets/images/product_avocado_salad.png',
                            },
                            {
                              'name': 'Chicken Egg Indonesia',
                              'originalPrice': 12.4,
                              'discountedPrice': 9.2,
                              'image': 'assets/images/product_chicken_egg.png',
                            },
                            {
                              'name': 'Basil Leaves and Avocado on ..Slice',
                              'originalPrice': 9.9,
                              'discountedPrice': 5.8,
                              'image':
                                  'assets/images/product_basil_avocado.png',
                            },
                          ];
                          final item = items[index];
                          return _GridProductCard(
                            name: item['name'] as String,
                            originalPrice: item['originalPrice'] as double,
                            discountedPrice: item['discountedPrice'] as double,
                            image: item['image'] as String,
                          );
                        },
                      )
                    : ListView(
                        children: [
                          _FoodItemWithRating(
                            rating: 3.6,
                            name: 'Avocado Blend with Topping Egg',
                            tags: 'Leaf ,Avocado ,Bread',
                            originalPrice: 9.9,
                            discountedPrice: 5.8,
                            image: 'assets/images/product_chicken_egg.png',
                          ),
                          const SizedBox(height: 16),
                          _FoodItemWithRating(
                            rating: 3.6,
                            name: 'Slices of Avocados at Original Bread',
                            tags: 'Leaf ,Avocado ,Bread',
                            originalPrice: 9.9,
                            discountedPrice: 5.8,
                            image: 'assets/images/product_avocado_slices.png',
                          ),
                          const SizedBox(height: 16),
                          _FoodItemWithRating(
                            rating: 3.6,
                            name: 'Green Avocados with Oats Bread',
                            tags: 'Leaf ,Avocado ,Bread',
                            originalPrice: 9.9,
                            discountedPrice: 5.8,
                            image:
                                'assets/images/product_avocado_oats_bread.png',
                          ),
                          const SizedBox(height: 16),
                          _FoodItemWithRating(
                            rating: 3.6,
                            name: 'Basil Leaves and Avocado on Sliced Bread',
                            tags: 'Leaf ,Avocado ,Bread',
                            originalPrice: 9.9,
                            discountedPrice: 5.8,
                            image: 'assets/images/product_basil_avocado.png',
                          ),
                          const SizedBox(height: 16),
                          _FoodItemWithRating(
                            rating: 3.6,
                            name: 'Original Avocados from Medan',
                            tags: 'Leaf ,Avocado ,Bread',
                            originalPrice: 9.9,
                            discountedPrice: 5.8,
                            image: 'assets/images/product_avocado_medan.png',
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GridProductCard extends StatelessWidget {
  final String name;
  final double originalPrice;
  final double discountedPrice;
  final String image;

  const _GridProductCard({
    required this.name,
    required this.originalPrice,
    required this.discountedPrice,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                  child: Image.asset(
                    image,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: double.infinity,
                        color: Colors.grey[200],
                        child: const Icon(Icons.image_not_supported, size: 48),
                      );
                    },
                  ),
                ),
                // Rating Button Overlay (Bottom Right)
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF9800),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        5,
                        (index) => const Icon(
                          Icons.star,
                          color: Colors.white,
                          size: 12,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Name
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF111827),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                // Price
                Row(
                  children: [
                    Text(
                      '\$${originalPrice.toStringAsFixed(1)}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF9CA3AF),
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '\$${discountedPrice.toStringAsFixed(1)}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RatingBadge extends StatelessWidget {
  final double rating;

  const _RatingBadge({required this.rating});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFFB74D), // Yellow-orange color
        borderRadius: BorderRadius.circular(20), // Pill shape
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            rating.toStringAsFixed(1),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.star, color: Colors.white, size: 12),
        ],
      ),
    );
  }
}

class _FoodItemWithRating extends StatelessWidget {
  final double rating;
  final String name;
  final String tags;
  final double originalPrice;
  final double discountedPrice;
  final String image;

  const _FoodItemWithRating({
    required this.rating,
    required this.name,
    required this.tags,
    required this.originalPrice,
    required this.discountedPrice,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Rating Badge (Left)
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: _RatingBadge(rating: rating),
        ),
        const SizedBox(width: 12),
        // Food Item (Right)
        Expanded(
          child: _FoodItem(
            name: name,
            tags: tags,
            originalPrice: originalPrice,
            discountedPrice: discountedPrice,
            image: image,
          ),
        ),
      ],
    );
  }
}

class _FoodItem extends StatelessWidget {
  final String name;
  final String tags;
  final double originalPrice;
  final double discountedPrice;
  final String image;

  const _FoodItem({
    required this.name,
    required this.tags,
    required this.originalPrice,
    required this.discountedPrice,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Food Details
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Food Name
              Text(
                name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 4),
              // Tags
              Text(
                tags,
                style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
              ),
              const SizedBox(height: 4),
              // Price
              Row(
                children: [
                  Text(
                    '\$${originalPrice.toStringAsFixed(1)}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF9CA3AF),
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '\$${discountedPrice.toStringAsFixed(1)}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        // Thumbnail Image
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              image,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 80,
                  height: 80,
                  color: Colors.grey[200],
                  child: const Icon(Icons.image_not_supported, size: 32),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
