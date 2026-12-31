import 'package:flutter/material.dart';

// The side menu
Widget buildDrawer(String userName) {
  return Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        Container(
          color: Colors.deepPurple,
          padding: EdgeInsets.fromLTRB(10, 55, 20, 25),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white70,
                child: Icon(Icons.person, color: Colors.deepPurple, size: 32),
              ),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userName,
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'View Profile',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        drawerItem(Icons.group_add_outlined, 'New Group'),
        drawerItem(Icons.lock_outline, 'New Secret Chat'),
        drawerItem(Icons.campaign_outlined, 'New Channel'),
        Divider(),
        drawerItem(Icons.person_outline, 'Contacts'),
        drawerItem(Icons.bookmark_border, 'Saved Messages'),
        drawerItem(Icons.settings_outlined, 'Settings'),
        Divider(),
        drawerItem(Icons.help_outline, 'App FAQ'),
      ],
    ),
  );
}

Widget drawerItem(IconData icon, String title) {
  return ListTile(leading: Icon(icon), title: Text(title), onTap: () {});
}
