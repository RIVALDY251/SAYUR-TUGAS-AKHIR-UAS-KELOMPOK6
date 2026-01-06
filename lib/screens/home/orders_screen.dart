import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'order_details_screen.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  String selectedFilter = 'On Delivery'; // Default filter

  // Order data for different filters
  final Map<String, List<Map<String, dynamic>>> orderData = {
    'All': [
      {
        'name': 'Melted Omelette with Spicy Chilli',
        'quantity': 2,
        'unitPrice': 5.8,
        'totalPrice': 11.6,
        'image': 'assets/images/product_chicken_egg.png',
      },
      {
        'name': 'Avocado Blend with Topping Egg',
        'quantity': 1,
        'unitPrice': 8.6,
        'totalPrice': 8.6,
        'image': 'assets/images/product_chicken_egg.png',
      },
      {
        'name': 'Random Vegetables for Breakfast',
        'quantity': 2,
        'unitPrice': 5.8,
        'totalPrice': 11.6,
        'image': 'assets/images/product_juice_combo.png',
      },
    ],
    'On Delivery': [
      {
        'name': 'Avocado Blend with Topping Egg',
        'quantity': 2,
        'unitPrice': 5.8,
        'totalPrice': 11.6,
        'image': 'assets/images/product_basil_avocado.png',
      },
      {
        'name': 'Random Vegetables for Breakfast',
        'quantity': 2,
        'unitPrice': 5.8,
        'totalPrice': 11.6,
        'image': 'assets/images/product_avocado_salad.png',
      },
      {
        'name': 'Melted Omelette with Spicy Chilli',
        'quantity': 2,
        'unitPrice': 5.8,
        'totalPrice': 11.6,
        'image': 'assets/images/product_chicken_egg.png',
      },
    ],
    'Done': [
      {
        'name': 'Random Vegetables for Breakfast',
        'quantity': 2,
        'unitPrice': 5.8,
        'totalPrice': 11.6,
        'image': 'assets/images/product_juice_combo.png',
      },
      {
        'name': 'Melted Omelette with Spicy Chilli',
        'quantity': 2,
        'unitPrice': 5.8,
        'totalPrice': 11.6,
        'image': 'assets/images/product_chicken_egg.png',
      },
      {
        'name': 'Avocado Blend with Topping Egg',
        'quantity': 2,
        'unitPrice': 5.8,
        'totalPrice': 11.6,
        'image': 'assets/images/product_basil_avocado.png',
      },
    ],
  };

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
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Logo (left)
                  IconButton(
                    icon: const Icon(Icons.arrow_back, size: 24),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  // Title (center)
                  const Expanded(
                    child: Text(
                      'Orders',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111827),
                      ),
                    ),
                  ),
                  // Hamburger menu (right)
                  IconButton(
                    icon: const Icon(Icons.menu, size: 24),
                    onPressed: () {
                      Scaffold.of(context).openEndDrawer();
                    },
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
                    hintText: 'Search Order ID or Product',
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
            // Filter Tabs
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _FilterTab(
                    label: 'Done',
                    isSelected: selectedFilter == 'Done',
                    onTap: () {
                      setState(() {
                        selectedFilter = 'Done';
                      });
                    },
                  ),
                  const SizedBox(width: 8),
                  _FilterTab(
                    label: 'On Delivery',
                    isSelected: selectedFilter == 'On Delivery',
                    onTap: () {
                      setState(() {
                        selectedFilter = 'On Delivery';
                      });
                    },
                  ),
                  const SizedBox(width: 8),
                  _FilterTab(
                    label: 'All',
                    isSelected: selectedFilter == 'All',
                    onTap: () {
                      setState(() {
                        selectedFilter = 'All';
                      });
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Order List
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: orderData[selectedFilter]!.length,
                separatorBuilder: (context, index) => Divider(
                  color: const Color(
                    0xFFFF9800,
                  ).withAlpha(77), // 0.3 opacity = 77/255
                  thickness: 1,
                ),
                itemBuilder: (context, index) {
                  final order = orderData[selectedFilter]![index];
                  return _OrderItem(
                    name: order['name'] as String,
                    quantity: order['quantity'] as int,
                    unitPrice: order['unitPrice'] as double,
                    totalPrice: order['totalPrice'] as double,
                    image: order['image'] as String,
                  );
                },
              ),
            ),
            // Place Order Button
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const OrderDetailsScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'PLACE ORDER',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterTab extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(8),
            border: isSelected
                ? Border.all(color: const Color(0xFFE5E7EB), width: 1)
                : null,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              color: const Color(0xFF111827),
            ),
          ),
        ),
      ),
    );
  }
}

class _OrderItem extends StatelessWidget {
  final String name;
  final int quantity;
  final double unitPrice;
  final double totalPrice;
  final String image;

  const _OrderItem({
    required this.name,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Total Price (Left - Green)
          Text(
            '\$${totalPrice.toStringAsFixed(1)}',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          // Quantity
          Text(
            '${quantity}X',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(width: 12),
          // Item Details (Right)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Item Name
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 4),
                // Unit Price
                Text(
                  '\$${unitPrice.toStringAsFixed(1)}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF111827),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Image (Right)
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                image,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 60,
                    height: 60,
                    color: Colors.grey[200],
                    child: const Icon(Icons.image_not_supported, size: 24),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
