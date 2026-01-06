import 'package:flutter/material.dart';
import '../screens/home/home_screen.dart';
import '../screens/placeholders/cart_screen.dart';
import '../screens/home/profile_screen.dart';
import '../screens/placeholders/shop_screen.dart';
import '../screens/placeholders/wishlist_screen.dart';

class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  final int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    ShopScreen(),
    CartScreen(),
    WishlistScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
    );
  }
}
