import 'package:flutter/material.dart';

// The bottom navigation bar
Widget buildBottomBar() {
  return BottomNavigationBar(
    selectedItemColor: Colors.deepPurple,
    items: [
      BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Dashboard'),
      BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), label: 'Orders'),
      BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
    ],
  );
}
