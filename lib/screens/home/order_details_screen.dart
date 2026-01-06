import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'profile_screen_drawer.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;

// Global scaffold key for reliably opening the drawer from this screen.
final GlobalKey<ScaffoldState> _orderDetailsScaffoldKey = GlobalKey<ScaffoldState>();

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _orderDetailsScaffoldKey,
      backgroundColor: Colors.white,
      // Use endDrawer because the menu icon is placed on the right side.
      endDrawer: const ProfileMenuDrawer(),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.more_vert, size: 24),
                    onPressed: () {
                      // Debug log to verify tap handling
                      // ignore: avoid_print
                      print('OrderDetails: menu icon tapped');
                      _orderDetailsScaffoldKey.currentState?.openEndDrawer();
                    },
                  ),
                  const Expanded(
                    child: Text(
                      'Details',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111827),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_forward, size: 24),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            // Map Section (interactive). By default this shows FlutterMap (OpenStreetMap).
            // To use Google Maps, set `_useGoogleMaps = true` and add API keys (see README comments).
            SizedBox(
              height: 250,
              child: _MapSwitcher(),
            ),
            // Courier and Delivery Information
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      // Phone Icon
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.phone,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      // On Delivery Button
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF9800),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'On Delivery',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const Spacer(),
                      // Checkmark Icon
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Courier Details
                  Row(
                    children: [
                      // Profile Picture
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.person,
                          size: 30,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Courier',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF6B7280),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Hawkins Ochouv',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF111827),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Delivery Address
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 20,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Corner St Franklin Avenue 23574',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(),
            // Order Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: const Text(
                      'Items 5',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111827),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: [
                        _OrderDetailItem(
                          name: 'Avocado Blend with Topping Egg',
                          quantity: 1,
                          price: 8.6,
                          image: 'assets/images/product_chicken_egg.png',
                        ),
                        const SizedBox(height: 12),
                        _OrderDetailItem(
                          name: 'Random Vegetables for Breakfast',
                          quantity: 2,
                          price: 5.8,
                          image: 'assets/images/product_avocado_salad.png',
                        ),
                        const SizedBox(height: 12),
                        _OrderDetailItem(
                          name: 'Avocado Blend with Topping Egg',
                          quantity: 2,
                          price: 5.8,
                          image: 'assets/images/product_basil_avocado.png',
                        ),
                        const SizedBox(height: 12),
                        _OrderDetailItem(
                          name: 'Melted Omelette with Spicy Chilli',
                          quantity: 2,
                          price: 5.8,
                          image: 'assets/images/product_chicken_egg.png',
                        ),
                        const SizedBox(height: 12),
                        _OrderDetailItem(
                          name: 'Random Vegetables for Breakfast',
                          quantity: 2,
                          price: 5.8,
                          image: 'assets/images/product_juice_combo.png',
                        ),
                      ],
                    ),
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

class _OrderDetailItem extends StatelessWidget {
  final String name;
  final int quantity;
  final double price;
  final String image;

  const _OrderDetailItem({
    required this.name,
    required this.quantity,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Item Details
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    '${quantity}X',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '\$${price.toStringAsFixed(1)}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        // Image
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
          ),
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
    );
  }
}

// Map switcher widget: prefers Google Maps if enabled, otherwise uses flutter_map.
class _MapSwitcher extends StatefulWidget {
  const _MapSwitcher();

  @override
  State<_MapSwitcher> createState() => _MapSwitcherState();
}

class _MapSwitcherState extends State<_MapSwitcher> {
  // Toggle this to true to try Google Maps (requires platform API key setup).
  static const bool _useGoogleMaps = true;

  // Default coordinates (Jakarta) — replace with real courier location as needed.
  final LatLng _defaultPoint = LatLng(-6.200000, 106.816666);

  @override
  Widget build(BuildContext context) {
    if (_useGoogleMaps) {
      return _GoogleMapView(point: _defaultPoint);
    }
    return FlutterMap(
      // Use default MapOptions to avoid dependency API mismatches.
      options: MapOptions(),
      children: [
        TileLayer(
          urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
          subdomains: const ['a', 'b', 'c'],
          userAgentPackageName: 'com.example.sayur_app',
        ),
        MarkerLayer(
          markers: [
            Marker(
              width: 40,
              height: 40,
              point: _defaultPoint,
              // Marker expects a Widget for its child; provide the widget directly.
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.person_pin_circle, color: Colors.white, size: 28),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _GoogleMapView extends StatefulWidget {
  final LatLng point;
  const _GoogleMapView({required this.point});

  @override
  State<_GoogleMapView> createState() => _GoogleMapViewState();
}

class _GoogleMapViewState extends State<_GoogleMapView> {
  late final gmaps.CameraPosition _initialCamera;
  // ignore: unused_field
  gmaps.GoogleMapController? _controller;

  @override
  void initState() {
    super.initState();
    _initialCamera = gmaps.CameraPosition(
      target: gmaps.LatLng(widget.point.latitude, widget.point.longitude),
      zoom: 13.0,
    );
  }

  @override
  Widget build(BuildContext context) {
    return gmaps.GoogleMap(
      initialCameraPosition: _initialCamera,
      myLocationEnabled: false,
      zoomControlsEnabled: false,
      onMapCreated: (ctrl) => _controller = ctrl,
      markers: {
        gmaps.Marker(
          markerId: const gmaps.MarkerId('courier'),
          position: gmaps.LatLng(widget.point.latitude, widget.point.longitude),
          infoWindow: const gmaps.InfoWindow(title: 'Courier'),
        ),
      },
    );
  }
}

