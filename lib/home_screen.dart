import 'package:flutter/material.dart';
import 'package:single_serving_friend/view_account_screen.dart';
import 'package:single_serving_friend/request_assistance_screen.dart';
import 'package:single_serving_friend/theme_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ViewAccountScreen())),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => _showSettings(context),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Welcome back!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              const Text('What do you need help with today?', style: TextStyle(fontSize: 18, color: Colors.grey)),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RequestAssistanceScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                child: const Text('Request Assistance'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSettings(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    showModalBottomSheet(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) => Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Settings', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text('Dark Mode'),
                value: themeProvider.themeMode == ThemeMode.dark,
                onChanged: (val) {
                  setState(() => themeProvider.toggleTheme(val));
                },
              ),
              const SizedBox(height: 16),
              const Text('Primary Color'),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _colorButton(ctx, Colors.blue, themeProvider),
                  _colorButton(ctx, Colors.green, themeProvider),
                  _colorButton(ctx, Colors.purple, themeProvider),
                  _colorButton(ctx, Colors.orange, themeProvider),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _colorButton(BuildContext context, Color color, ThemeProvider provider) {
    return GestureDetector(
      onTap: () => provider.setPrimaryColor(color),
      child: Container(
        width: 40, height: 40,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: provider.primaryColor == color ? Colors.white : Colors.transparent, width: 3),
        ),
      ),
    );
  }
}