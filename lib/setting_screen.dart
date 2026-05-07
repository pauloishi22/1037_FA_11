import 'package:flutter/material.dart';
import 'profile_screen.dart';

class SettingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
        centerTitle: true,
        titleTextStyle: TextStyle(fontWeight: FontWeight.bold),
        backgroundColor: Colors.blueGrey,
      ),

      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
          SizedBox(height: 10),
          Text('Oishi Paul', textAlign: TextAlign.center),
          Text('CSE - 63rd Batch', textAlign: TextAlign.center),
          SizedBox(height: 20),

          _buildSettingItem(
            Icons.person,
            'My Profile',
            subtitle: 'View and edit your info',
          ),
          _buildSettingItem(
            Icons.lock,
            'Privacy',
            subtitle: 'Manage permissions',
          ),
          _buildSettingItem(
            Icons.security,
            'Security',
            subtitle: 'Password & 2FA',
          ),
          _buildSettingItem(Icons.dark_mode, 'Dark Mode'),
          _buildSettingItem(Icons.notifications_active, 'Notifications'),
          _buildSettingItem(Icons.language, 'Language', subtitle: 'Bangla'),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ProfileScreen()),
            ),
            child: Text('Go to Profile'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {},
            child: Text('Log Out'),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem(IconData icon, String title, {String? subtitle}) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
    );
  }
}
