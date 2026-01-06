import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/product.dart';
import '../product/product_detail_screen.dart';
import 'search_screen.dart';
import 'orders_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';
import 'messages_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      endDrawer: _MainMenuDrawer(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _Header(),
              const SizedBox(height: 16),
              // Search Bar
              _SearchBar(),
              const SizedBox(height: 24),
              // Ingredients Section
              _IngredientsSection(),
              const SizedBox(height: 24),
              // Promotional Banners Section
              _PromotionalBannersSection(),
              const SizedBox(height: 24),
              // Top Rated Menus Section
              _TopRatedMenusSection(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

// Header with bell, title, and menu
class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Bell icon with notification dot (Left)
          Stack(
            children: [
              IconButton(
                icon: Icon(
                  Icons.notifications_outlined,
                  size: 24,
                  color: AppColors.primary,
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const NotificationsScreen(),
                    ),
                  );
                },
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF9800),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          // Title (Center)
          const Expanded(
            child: Text(
              'Home',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111827),
              ),
            ),
          ),
          // Hamburger menu icon (Right)
          IconButton(
            icon: const Icon(Icons.menu, size: 24),
            onPressed: () {
              Scaffold.of(context).openEndDrawer();
            },
          ),
        ],
      ),
    );
  }
}

// Search Bar
class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        onTap: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const SearchScreen()));
        },
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            enabled: false,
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
    );
  }
}

// Ingredients Section
class _IngredientsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const SearchScreen()),
                  );
                },
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primary, width: 1),
                  ),
                  child: Icon(
                    Icons.chevron_right,
                    color: AppColors.primary,
                    size: 16,
                  ),
                ),
              ),
              const Text(
                'Ingredients',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF111827),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // Horizontal Scrollable Icons
        SizedBox(
          height: 100,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _IngredientItem(
                icon: 'assets/images/ingredient_corn.png',
                label: 'Corn',
              ),
              const SizedBox(width: 12),
              _IngredientItem(
                icon: 'assets/images/ingredient_strawberry.png',
                label: 'Strawberry',
              ),
              const SizedBox(width: 12),
              _IngredientItem(
                icon: 'assets/images/ingredient_banana.png',
                label: 'Banana',
              ),
              const SizedBox(width: 12),
              _IngredientItem(
                icon: 'assets/images/ingredient_aubergine.png',
                label: 'Aubergine',
              ),
              const SizedBox(width: 12),
              _IngredientItem(
                icon: 'assets/images/ingredient_grapes.png',
                label: 'Grapes',
              ),
              const SizedBox(width: 12),
              _IngredientItem(
                icon: 'assets/images/ingredient_coconut.png',
                label: 'Coconut',
              ),
              const SizedBox(width: 12),
              _IngredientItem(
                icon: 'assets/images/ingredient_tomato.png',
                label: 'Tomato',
              ),
              const SizedBox(width: 12),
              _IngredientItem(
                icon: 'assets/images/ingredient_carrot.png',
                label: 'Carrot',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _IngredientItem extends StatelessWidget {
  final String icon;
  final String label;

  const _IngredientItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                // ignore: deprecated_member_use
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ClipOval(
            child: Image.asset(
              icon,
              width: 64,
              height: 64,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 64,
                  height: 64,
                  color: Colors.grey[200],
                  child: const Icon(Icons.image_not_supported, size: 32),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Color(0xFF111827)),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

// Promotional Banners Section
class _PromotionalBannersSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary, width: 1),
                ),
                child: Icon(
                  Icons.chevron_right,
                  color: AppColors.primary,
                  size: 16,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // Horizontal Scrollable Banners
        SizedBox(
          height: 180,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _PromotionalBanner(image: 'assets/images/banner_1.png'),
              const SizedBox(width: 12),
              _PromotionalBanner(image: 'assets/images/banner_2.png'),
              const SizedBox(width: 12),
              _PromotionalBanner(image: 'assets/images/banner_3.png'),
            ],
          ),
        ),
      ],
    );
  }
}

class _PromotionalBanner extends StatelessWidget {
  final String image;

  const _PromotionalBanner({required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      height: 180,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          image,
          width: 300,
          height: 180,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: 300,
              height: 180,
              color: Colors.grey[200],
              child: const Icon(Icons.image_not_supported, size: 48),
            );
          },
        ),
      ),
    );
  }
}

// Top Rated Menus Section
class _TopRatedMenusSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const SearchScreen()),
                  );
                },
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primary, width: 1),
                  ),
                  child: Icon(
                    Icons.chevron_right,
                    color: AppColors.primary,
                    size: 16,
                  ),
                ),
              ),
              const Text(
                'Top Rated Menus',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF111827),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // Product Grid
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 0.75,
            children: [
              _ProductCard(
                image: 'assets/images/product_juice_combo.png',
                name: 'Fresh Green Fruits Juice Combo',
                originalPrice: 12.4,
                discountedPrice: 9.2,
                rating: 5,
              ),
              _ProductCard(
                image: 'assets/images/product_avocado_salad.png',
                name: 'Avocado Salad With Yoghurt',
                originalPrice: 9.9,
                discountedPrice: 5.8,
                rating: 5,
              ),
              _ProductCard(
                image: 'assets/images/product_chicken_egg.png',
                name: 'Chicken Egg Indonesia',
                originalPrice: 12.4,
                discountedPrice: 9.2,
                rating: 5,
              ),
              _ProductCard(
                image: 'assets/images/product_basil_avocado.png',
                name: 'Basil Leaves and Avocado on Toast Slice',
                originalPrice: 9.9,
                discountedPrice: 5.8,
                rating: 5,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProductCard extends StatelessWidget {
  final String image;
  final String name;
  final double originalPrice;
  final double discountedPrice;
  final int rating;

  const _ProductCard({
    required this.image,
    required this.name,
    required this.originalPrice,
    required this.discountedPrice,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
      ),
      child: InkWell(
        onTap: () {
          final product = Product(
            id: name.replaceAll(' ', '_').toLowerCase(),
            name: name,
            unit: '1 pc',
            price: discountedPrice,
            rating: rating.toDouble(),
            images: [image],
            description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. This is a sample description.',
            category: 'Uncategorized',
          );
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProductDetailScreen(product: product)));
        },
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
                  // Rating Button Overlay
                  Positioned(
                    bottom: 8,
                    left: 8,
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
                          fontSize: 16,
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
      ),
    );
  }
}

// Main Menu Drawer
class _MainMenuDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.7,
      child: SafeArea(
        child: Column(
          children: [
            // Close Button
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: const Icon(Icons.close, size: 24),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            // Title
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Main Menu',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF111827),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Menu Items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _MenuItem(
                    icon: Icons.home,
                    title: 'Home',
                    isActive: true,
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  _MenuItem(
                    icon: Icons.shopping_cart,
                    title: 'My Order',
                    onTap: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const OrdersScreen()),
                      );
                    },
                  ),
                  _MenuItem(
                    icon: Icons.notifications,
                    title: 'Notifications (2)',
                    onTap: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const NotificationsScreen(),
                        ),
                      );
                    },
                  ),
                  _MenuItem(
                    icon: Icons.person,
                    title: 'Profile',
                    onTap: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const ProfileScreen(),
                        ),
                      );
                    },
                  ),
                  _MenuItem(
                    icon: Icons.message,
                    title: 'Message',
                    onTap: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const MessagesListScreen()),
                      );
                    },
                  ),
                  _MenuItem(
                    icon: Icons.grid_view,
                    title: 'Elements',
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  _MenuItem(
                    icon: Icons.settings,
                    title: 'Setting',
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  _MenuItem(
                    icon: Icons.power_settings_new,
                    title: 'Logout',
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            ),
            // Footer
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'Sayur Healthy Food',
                    style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'App Version 1.0.1',
                    style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.title,
    this.isActive = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        color: isActive
            // ignore: deprecated_member_use
            ? AppColors.primary.withOpacity(0.1)
            : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Icon(
              icon,
              size: 24,
              color: isActive ? AppColors.primary : const Color(0xFF6B7280),
            ),
            const SizedBox(width: 16),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                color: isActive ? AppColors.primary : const Color(0xFF111827),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
