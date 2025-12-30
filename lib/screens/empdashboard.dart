import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:provider/provider.dart';

import '../providers/complaint_provider.dart';

class Empdashboard extends StatefulWidget {
  const Empdashboard({super.key});

  @override
  State<Empdashboard> createState() => _EmpdashboardState();
}

class _EmpdashboardState extends State<Empdashboard> {
  @override
  int _selectedIndex = 0;

  // Pages to display based on the selected index
  final List<Widget> _pages = [
    const Center(child: Text('Home Page', style: TextStyle(fontSize: 24))),
    const Center(child: Text('Search Page', style: TextStyle(fontSize: 24))),
    const Center(child: Text('Profile Page', style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    Provider.of<ComplaintProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Curved Bottom Nav Bar')),
      body: _pages[_selectedIndex],
      // Display the selected page
      bottomNavigationBar: CurvedNavigationBar(
        index: _selectedIndex,
        height: 60,
        color:
            Theme.of(
              context,
            ).primaryColor, // Background color of the navigation bar
        buttonBackgroundColor:
            Theme.of(
              context,
            ).colorScheme.secondary, // Background color of the selected button
        backgroundColor:
            Colors.transparent, // Background color behind the navigation bar
        animationDuration: const Duration(milliseconds: 300),
        onTap: (index) {
          setState(() {
            _selectedIndex = index; // Update the selected index
          });
        },
        items: const [
          Icon(Icons.home, color: Colors.white), // Home icon
          Icon(Icons.search, color: Colors.white), // Search icon
          Icon(Icons.person, color: Colors.white), // Profile icon
        ],
      ),
    );
  }
}
