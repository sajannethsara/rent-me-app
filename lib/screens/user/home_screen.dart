import 'package:flutter/material.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mapbox;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class SearchableMapScreen extends StatefulWidget {
  const SearchableMapScreen({super.key});

  @override
  State<SearchableMapScreen> createState() => _SearchableMapScreenState();
}

class _SearchableMapScreenState extends State<SearchableMapScreen> {
  // _initializeMapbox();

  // mapbox.MapboxMap? _mapController;
  // bool _isSheetVisible = false; // track modal state
  PersistentBottomSheetController? _bottomSheetController;
  // @override
  // void initState() {
  //   super.initState();
  //   _initializeMapbox();
  // }
  // Future<void> _initializeMapbox() async {
  //   try {
  //     // Make sure to import 'package:flutter_dotenv/flutter_dotenv.dart';
  //     await dotenv.load(fileName: ".env");
  //     final accessToken = dotenv.env['MAPBOX_ACCESS_TOKEN'];
  //     if (accessToken == null || accessToken.isEmpty) {
  //       throw Exception(
  //         'Mapbox access token is missing or invalid in .env file',
  //       );
  //     }
  //     mapbox.MapboxOptions.setAccessToken(accessToken);
  //     print('Mapbox initialized');
  //   } catch (e) {
  //     print('Mapbox init error: $e');
  //     rethrow;
  //   }
  // }
    // _initializeMapbox();

  mapbox.MapboxMap? _mapController;
  bool _isSheetVisible = false; // track modal state
  // Handle modal open/close
  void _toggleBottomSheet() {
    if (_isSheetVisible) {
      // Hide
      _bottomSheetController?.close();
      _bottomSheetController = null;
      setState(() => _isSheetVisible = false);
    } else {
      // Show
      _bottomSheetController = Scaffold.of(context).showBottomSheet(
        (context) => Container(
          height: 250,
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Search Results",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.location_on),
                title: const Text("Colombo, Sri Lanka"),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.location_on),
                title: const Text("Kandy, Sri Lanka"),
                onTap: () {},
              ),
            ],
          ),
        ),
      );
      setState(() => _isSheetVisible = true);

      _bottomSheetController?.closed.then((_) {
        setState(() => _isSheetVisible = false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fullscreen Mapbox Map
          mapbox.MapWidget(
            styleUri: mapbox.MapboxStyles.LIGHT,
            cameraOptions: mapbox.CameraOptions(
              center: mapbox.Point(
                coordinates: mapbox.Position(79.8612, 6.9271), // Colombo
              ),
              zoom: 10.0,
            ),
            onMapCreated: (controller) {
              _mapController = controller;
            },
          ),

          // Search Box on Top
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: GestureDetector(
                onTap: _toggleBottomSheet,
                child: Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      )
                    ],
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.search, color: Colors.grey),
                      SizedBox(width: 8),
                      Text("Search location...",
                          style: TextStyle(color: Colors.grey, fontSize: 16)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
