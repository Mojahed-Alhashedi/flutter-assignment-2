import 'package:flutter/material.dart';
import 'bottom_bar.dart';
import 'drawer.dart';
import 'widgets.dart';

const String userName ="Mojahed Alhasedi";
const String appTitle = "Point of Sale";
const String revenueValue  = "\$1,250";
const int newOrdersCount = 32;
const String recentOrderTitle = "Order #5124 Completed";
const String recentOrderSubtitle = "Table 5 - \$45.50";

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  @override

  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Color(0xFFF4F5F7),
      drawer: buildDrawer(userName),
      bottomNavigationBar: buildBottomBar(selectedIndex, (index) {
        setState(() {
          selectedIndex = index;
        });
      }),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20),
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Builder(
                  builder: (context) => IconButton(
                    icon: Icon(Icons.menu),
                    style: IconButton.styleFrom(backgroundColor: Colors.white),
                    onPressed: () => Scaffold.of(context).openDrawer(),
                  ),
                ),
                Text(appTitle,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                CircleAvatar(
                  radius: 24,
                  backgroundColor: Colors.orange,
                  child: Icon(Icons.person, color: Colors.white),
                ),
              ],
            ),
            SizedBox(height: 28),
            Text('Welcome Back,', style: TextStyle(color: Colors.grey, fontSize: 17)),
            Text(userName,
                style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),

            // Revenue and orders cards
            Row(
              children: [
                statCard(Icons.attach_money, 'Revenue', revenueValue, Colors.teal),
                SizedBox(width: 16),
                statCard(Icons.shopping_bag_outlined, 'New Orders', newOrdersCount.toString(), Colors.orange),
              ],
            ),
            SizedBox(height: 28),

            sectionTitle('Menu & Actions'),
            SizedBox(height: 14),
            SizedBox(
              height: 112,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    menuCard(Icons.table_restaurant_outlined, 'Tables'),
                    menuCard(Icons.point_of_sale_outlined, 'Cashier'),
                    menuCard(Icons.receipt_long_outlined, 'Orders'),
                    menuCard(Icons.help_outline, 'Help'),
                    menuCard(Icons.assessment_outlined, 'Reports'),
                    menuCard(Icons.settings_outlined, 'Settings'),
                  ],
                ),
              ),
            ),
            SizedBox(height: 40),

            sectionTitle('Recent Activity'),
            SizedBox(height: 14),
            activityCard(Icons.receipt_long_outlined,
                recentOrderTitle, recentOrderSubtitle),
            activityCard(Icons.person_add_alt_outlined,
                'New Customer Registered', 'Just now'),
          ],
        ),
      ),
    );
  }
}

    

