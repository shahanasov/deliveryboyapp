import 'package:deliveryboyapp/contants/theme.dart';
import 'package:deliveryboyapp/firebase_options.dart';
import 'package:deliveryboyapp/view/auth/splash_screen.dart';
import 'package:deliveryboyapp/viewmodel/auth_viewmodel.dart';
import 'package:deliveryboyapp/viewmodel/bottom_nav_provider.dart';
import 'package:deliveryboyapp/viewmodel/location_provider.dart';
import 'package:deliveryboyapp/viewmodel/map_provider.dart';
import 'package:deliveryboyapp/viewmodel/order_provider.dart';
import 'package:deliveryboyapp/viewmodel/profile_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthOtpProvider()),
        ChangeNotifierProvider(create: (_) => BottomNavProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()..loadOrders()),
        ChangeNotifierProvider(create: (_) => LocationProvider()),
        ChangeNotifierProvider(
          create: (_) => MapProvider()
            ..setCurrentLocation()
            ..loadLocations(),
        ),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
      ],
      child: MaterialApp(
        title: 'Delivery Boy',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme, // Light Mode
        darkTheme: AppTheme.darkTheme, // Dark Mode
        themeMode: ThemeMode.system,
        home: const AuthWrapper(),
      ),
    );
  }
}


// 8086808600