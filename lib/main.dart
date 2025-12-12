import 'package:flutter/material.dart' as material;
import 'package:flutter/services.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'config/theme/app_theme.dart';
import 'config/theme/colors.dart';
import 'screens/home_screen.dart';
import 'screens/analytics_screen.dart';
import 'screens/cards_screen.dart';
import 'screens/transactions_screen.dart';
import 'widgets/navigation/bottom_nav_bar.dart';

void main() {
  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: material.Colors.transparent,
      statusBarIconBrightness: material.Brightness.light,
      systemNavigationBarColor: AppColors.cardBackground,
      systemNavigationBarIconBrightness: material.Brightness.light,
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ShadcnApp(
      title: 'Finance Dashboard',
      theme: AppTheme.shadTheme,
      debugShowCheckedModeBanner: false,
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    AnalyticsScreen(),
    CardsScreen(),
    TransactionsScreen(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return material.Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: Stack(
        children: [
          // Main content
          material.IndexedStack(index: _currentIndex, children: _screens),

          // Floating navigation bar
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: BottomNavBar(
              currentIndex: _currentIndex,
              onTap: _onTabTapped,
            ),
          ),
        ],
      ),
    );
  }
}
