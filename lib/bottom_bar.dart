import 'package:flutter/material.dart';

// The bottom navigation bar
// Widget buildBottomBar(int selectedIndex, ValueChanged<int> onTap) {
//   return BottomNavigationBar(
//     currentIndex: selectedIndex,
//     onTap: onTap,
//     selectedItemColor: Colors.deepPurple,
//     unselectedItemColor: Colors.grey,
//     selectedLabelStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//     unselectedLabelStyle: TextStyle(fontSize: 12),
//     backgroundColor: const Color(0xFFF3EFFF),
//     elevation: 240,
//     selectedIconTheme: IconThemeData(size: 30),
//     unselectedIconTheme: IconThemeData(size: 24),
//     type: BottomNavigationBarType.fixed,
//     items: [
//       BottomNavigationBarItem(
//         icon: Icon(Icons.dashboard_outlined),
//         activeIcon: Icon(Icons.dashboard),
//         label: 'Dashboard',
//         tooltip: 'Open Dashboard',
//       ),
//       BottomNavigationBarItem(
//         icon: Badge(
//           label: Text('0'), 
//           child: Icon(Icons.receipt_long_outlined)),
//           activeIcon: Badge(
//           label: Text('3'),
//           child: Icon(Icons.receipt_long)),
//         label: 'Orders',
//         tooltip: 'Open Orders',
//       ),
//       BottomNavigationBarItem(
//         icon: Icon(Icons.person_outline),
//         activeIcon: Icon(Icons.person),
//         label: 'Profile',
//         tooltip: 'Open Profile',
//       ),
//       BottomNavigationBarItem(
//         icon: Icon(Icons.settings_outlined),
//         activeIcon: Icon(Icons.settings),
//         label: 'Settings',
//         tooltip: 'Open Settings',
//       ),
//     ],
//   );
// }


Widget buildBottomBar(int selectedIndex, ValueChanged<int> onTap) {
  return NavigationBar(
    selectedIndex: selectedIndex,
    onDestinationSelected: onTap,
    indicatorColor: Colors.deepPurple.shade100,
    labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
    destinations: [
      NavigationDestination(
        icon: Icon(Icons.dashboard_outlined),
        selectedIcon: Icon(Icons.dashboard),
        label: 'Dashboard',
        tooltip: 'Open dashboard',
      ),
      NavigationDestination(
        icon: Badge(
          label: Text('3'),
          child: Icon(Icons.receipt_long_outlined),
        ),
        selectedIcon: Badge(
          label: Text('3'),
          child: Icon(Icons.receipt_long),
        ),
        label: 'Orders',
        tooltip: 'Open orders',
      ),
      NavigationDestination(
        icon: Icon(Icons.settings_outlined),
        selectedIcon: Icon(Icons.settings),
        label: 'Settings',
        tooltip: 'Open settings',
      ),
      NavigationDestination(
        icon: Icon(Icons.person_outline),
        selectedIcon: Icon(Icons.person),
        label: 'Profile',
        tooltip: 'Open profile',
      ),
      
    ],
  );
}