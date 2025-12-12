// pages/dashboard_page.dart
import 'package:admin/pages/analytics_page.dart';
import 'package:admin/pages/application_tracking_page.dart';
import 'package:admin/pages/user_management_page.dart';
import 'package:flutter/material.dart';
import '../widgets/sidebar_navigation.dart';
import '../widgets/dashboard_content.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  bool _isSidebarCollapsed = false;

  final List<Widget> _pages = [
    const DashboardHome(),
    const ApplicationTrackingPage(),
    const UserManagementPage(),
    const AnalyticsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: Row(
        children: [
          SidebarNavigation(
            selectedIndex: _selectedIndex,
            onItemSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            isCollapsed: _isSidebarCollapsed,
            onToggleCollapse: (collapsed) {
              setState(() {
                _isSidebarCollapsed = collapsed;
              });
            },
          ),
          Expanded(
            child: IndexedStack(index: _selectedIndex, children: _pages),
          ),
        ],
      ),
    );
  }
}
