import 'package:flutter/material.dart';
import 'jobber_dashboard_screen.dart';
import 'jobber_orders_screen.dart';
import 'jobber_drivers_screen.dart';
import 'jobber_more_screen.dart';

class JobberMainScreen extends StatefulWidget {
  const JobberMainScreen({super.key});

  @override
  State<JobberMainScreen> createState() => _JobberMainScreenState();
}

class _JobberMainScreenState extends State<JobberMainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const JobberDashboardScreen(),
    const JobberOrdersScreen(),
    const JobberDriversScreen(),
    const JobberMoreScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            activeIcon: Icon(Icons.receipt_long),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_shipping_outlined),
            activeIcon: Icon(Icons.local_shipping),
            label: 'Drivers',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz),
            activeIcon: Icon(Icons.more_horiz),
            label: 'More',
          ),
        ],
      ),
    );
  }
}
