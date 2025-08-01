import 'package:flutter/material.dart';
import 'package:portfolio/narpoint.dart';

class DrawerMobile extends StatelessWidget {
  const DrawerMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(top: 20, left: 20, bottom: 20),
              child: IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: Icon(Icons.close, color: Colors.white),
              ),
            ),
          ),
          for (int i = 0; i < narIcons.length; i++)
            ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 20),
              leading: Icon(narIcons[i], color: Colors.white),
              title: Text(
                narItems[i],
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                // Handle navigation
              },
            ),
        ],
      ),
    );
  }
}
