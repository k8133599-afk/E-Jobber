import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

// Models
import 'models/models.dart';

// Providers
import 'providers/auth_provider.dart';
import 'providers/orders_provider.dart';
import 'providers/tank_provider.dart';
import 'providers/driver_provider.dart';

// Screens
import 'screens/common/role_selection_screen.dart';
import 'screens/retailer/retailer_main_screen.dart';
import 'screens/jobber/jobber_main_screen.dart';
import 'screens/driver/driver_main_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FuelJobberApp());
}

class FuelJobberApp extends StatelessWidget {
  const FuelJobberApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => OrdersProvider()),
        ChangeNotifierProvider(create: (_) => TankProvider()),
        ChangeNotifierProvider(create: (_) => DriverProvider()),
      ],
      child: MaterialApp(
        title: 'FuelJobber',
        debugShowCheckedModeBanner: false,
        theme: _buildTheme(),
        home: const AppEntryPoint(),
      ),
    );
  }

  ThemeData _buildTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF1E88E5),
        primary: const Color(0xFF1E88E5),
        secondary: const Color(0xFFFFA726),
        error: const Color(0xFFE53935),
        surface: Colors.white,
        background: const Color(0xFFF5F7FA),
      ),
      textTheme: GoogleFonts.interTextTheme(),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xFF1E88E5),
        unselectedItemColor: Color(0xFF9E9E9E),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: const Color(0xFF1E88E5),
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFF1E88E5),
          minimumSize: const Size(double.infinity, 52),
          side: const BorderSide(color: Color(0xFF1E88E5)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF1E88E5), width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }
}

class AppEntryPoint extends StatelessWidget {
  const AppEntryPoint({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, auth, child) {
        // Show role selection if no user logged in
        if (auth.currentUser == null) {
          return const RoleSelectionScreen();
        }

        // Route based on user role
        if (auth.currentUser!.role == UserRole.retailer) {
          return const RetailerMainScreen();
        } else if (auth.currentUser!.role == UserRole.jobber) {
          return const JobberMainScreen();
        } else {
          return const DriverMainScreen();
        }
      },
    );
  }
}
