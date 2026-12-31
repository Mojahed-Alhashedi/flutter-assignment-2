import 'package:flutter/material.dart';

// The bottom navigation bar
Widget buildBottomBar() {
  return BottomNavigationBar(
    selectedItemColor: Colors.deepPurple,
    unselectedItemColor: Colors.grey,
    showSelectedLabels: false,
    showUnselectedLabels: false,
    selectedIconTheme: IconThemeData(size: 30),
    unselectedIconTheme: IconThemeData(size: 24),
    type: BottomNavigationBarType.fixed,
    items: [
      BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Dashboard'),
      BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), label: 'Orders'),
      BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
      BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'Settings'),
      
    ],
  );
}
