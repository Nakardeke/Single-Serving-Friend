import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';

class ViewAccountScreen extends StatefulWidget {
  const ViewAccountScreen({super.key});

  @override
  State<ViewAccountScreen> createState() => _ViewAccountScreenState();
}

class _ViewAccountScreenState extends State<ViewAccountScreen> {
  Map<String, String> userData = {};

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userData = {
        'name': prefs.getString('user_name') ?? 'Not set',
        'email': prefs.getString('user_email') ?? 'Not set',
        'disabilities': prefs.getString('user_disabilities') ?? 'None',
        'personality': prefs.getString('user_personality') ?? 'Not described',
        'photo': prefs.getString('user_photo') ?? '',
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final photoPath = userData['photo'] ?? '';
    final hasPhoto = photoPath.isNotEmpty && File(photoPath).existsSync();

    return Scaffold(
      appBar: AppBar(title: const Text('My Account')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: CircleAvatar(
              radius: 60,
              backgroundImage: hasPhoto
                  ? FileImage(File(photoPath))
                  : const AssetImage('assets/images/app_icon.png') as ImageProvider,
            ),
          ),
          const SizedBox(height: 24),
          _buildInfoTile(Icons.person, 'Name', userData['name']!),
          _buildInfoTile(Icons.email, 'Email', userData['email']!),
          _buildInfoTile(Icons.accessibility_new, 'Disabilities', userData['disabilities']!),
          _buildInfoTile(Icons.sentiment_satisfied, 'Personality', userData['personality']!),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Back to Home'),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String label, String value) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value),
      ),
    );
  }
}