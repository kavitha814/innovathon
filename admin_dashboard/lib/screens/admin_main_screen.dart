import 'package:flutter/material.dart';
import '../theme.dart';
import 'dashboard_overview.dart';
import 'providers_list.dart';

class AdminMainScreen extends StatefulWidget {
  const AdminMainScreen({super.key});

  @override
  State<AdminMainScreen> createState() => _AdminMainScreenState();
}

class _AdminMainScreenState extends State<AdminMainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const DashboardOverviewScreen(),
    const ProvidersListScreen(),
    const Center(child: Text('Users Management (Coming Soon)')),
    const Center(child: Text('Analytics (Coming Soon)')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          NavigationRail(
            extended: MediaQuery.of(context).size.width >= 1000,
            destinations: const [
              NavigationRailDestination(icon: Icon(Icons.dashboard), label: Text('Overview')),
              NavigationRailDestination(icon: Icon(Icons.people), label: Text('Providers')),
              NavigationRailDestination(icon: Icon(Icons.person), label: Text('Users')),
              NavigationRailDestination(icon: Icon(Icons.bar_chart), label: Text('Analytics')),
            ],
            selectedIndex: _selectedIndex,
            onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
            backgroundColor: AppColors.primary.withValues(alpha: 0.05),
            selectedIconTheme: const IconThemeData(color: AppColors.primary),
            selectedLabelTextStyle: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
          ),
          const VerticalDivider(thickness: 1, width: 1),
          // Main Content
          Expanded(
            child: _screens[_selectedIndex],
          ),
        ],
      ),
    );
  }
}
