import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'screens/login_screen.dart';
import 'screens/user/profile_screen.dart';
import 'providers/app_provider.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mapbox;
// import 'services/ble_service.dart';
// import 'services/map_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  // Set Mapbox access token before running the app
  final accessToken = dotenv.env['MAPBOX_ACCESS_TOKEN'];
  if (accessToken == null || accessToken.isEmpty) {
    throw Exception('Mapbox access token is missing or invalid in .env file');
  }
  // For mapbox_maps_flutter < 0.3.0 use MapboxOptions.setAccessToken
  mapbox.MapboxOptions.setAccessToken(accessToken);
  
  // Initialize MapService
  // final mapService = MapService();
  // await mapService.init();
  
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppProvider())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const LoginScreen(),
        routes: {
          '/login': (_) => LoginScreen(),
          '/user_profile': (_) => ProfileScreen(),
        },
      ),
    ),
  );
}

