import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_colors.dart';
import 'core/constants/app_theme.dart';
import 'core/services/firebase_service.dart';
import 'providers/auth_provider.dart';
import 'providers/order_provider.dart';
import 'providers/product_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/loyalty_provider.dart';
import 'screens/auth/login_screen.dart';
import 'screens/customer/home_screen.dart';
import 'screens/admin/admin_pin_screen.dart';
import 'screens/staff/staff_pin_screen.dart';
import 'screens/staff/staff_dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final firebaseService = FirebaseService();
  await firebaseService.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => LoyaltyProvider()),
      ],
      child: MaterialApp(
        title: 'E-LAW',
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        home: const AuthWrapper(),
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    print(
      '🔍 AuthWrapper: isLoading=${authProvider.isLoading}, isAuthenticated=${authProvider.isAuthenticated}',
    );

    if (authProvider.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (authProvider.isAuthenticated) {
      // Admin - goes to Admin PIN screen
      if (authProvider.isAdmin) {
        print('🔍 AuthWrapper: Admin user, showing AdminPinScreen');
        return const AdminPinScreen();
      }

      // Staff - goes to Staff PIN screen
      if (authProvider.isStaff) {
        print('🔍 AuthWrapper: Staff user, showing StaffPinScreen');
        return const StaffPinScreen();
      }

      // Customer - goes to Home Screen
      print('🔍 AuthWrapper: Customer user, showing HomeScreen');
      return const HomeScreen();
    }

    print('🔍 AuthWrapper: User not authenticated, showing LoginScreen');
    return const LoginScreen();
  }
}
