import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
        actions: [
          IconButton(
        icon: Icon(Icons.logout),
        onPressed: () {
          // Add your logout logic here
          // Navigator.of(context).pop();
          Navigator.pushReplacementNamed(context, '/login');
        },
        tooltip: 'Logout',
          ),
        ],
      ),
      body: Center(
        child: Text(
          'Profile Screen',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}