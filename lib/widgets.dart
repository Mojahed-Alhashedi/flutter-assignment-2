import 'package:flutter/material.dart';

// Small reusable pieces: write once, use many times
Widget sectionTitle(String text) {
  return Text(
    text,
    style: TextStyle(
      fontSize: 23,
      fontWeight: FontWeight.bold,
      color: const Color.fromARGB(150, 103, 58, 183),
      shadows: [
        Shadow(
          color: Colors.black.withOpacity(0.5),
          offset: Offset(1, 1.5),
          blurRadius: 0,
        ),
      ],
      
      fontStyle: FontStyle.italic,
      letterSpacing: 1.2,
      fontFamily: 'Roboto',
    ),
  );
}

Widget statCard(IconData icon, String title, String value, Color color) {
  return Expanded(
    child: Container(
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 34),
          SizedBox(height: 18),
          Text(title, style: TextStyle(color: Colors.white70)),
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              
              shadows: [
                Shadow(
                  color: Colors.black.withOpacity(0.5),
                  offset: Offset(1, 1.5),
                  blurRadius: 0,
                ),
              ],
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget menuCard(IconData icon, String title) {
  return Container(
    width: 105,
    margin: EdgeInsets.only(right: 14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.deepPurple, size: 34),
        SizedBox(height: 10),
        Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
      ],
    ),
  );
}

Widget activityCard(IconData icon, String title, String subtitle) {
  return Card(
    margin: EdgeInsets.only(bottom: 14),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: Color(0xFFEDE7F6),
        child: Icon(icon, color: Colors.deepPurple),
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      trailing: Icon(Icons.chevron_right),
    ),
  );
}
