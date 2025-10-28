import 'package:flutter/material.dart';
import 'package:animations/animations.dart';
import 'package:single_serving_friend/login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blueAccent, Colors.lightBlue],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Hero(
                tag: 'app_logo',
                child: AnimatedContainer(
                  duration: const Duration(seconds: 1),
                  curve: Curves.easeInOut,
                  child: Image.asset(
                    'assets/images/app_icon.png',
                    width: 150,
                    height: 150,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'Single Serving Friend',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 12),
              const Text(
                'Hire a temporary assistant for errands, shopping, or company',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.white70),
              ),
              const SizedBox(height: 50),
              OpenContainer(
                transitionType: ContainerTransitionType.fadeThrough,
                closedElevation: 6,
                closedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                closedBuilder: (context, openContainer) => ElevatedButton(
                  onPressed: openContainer,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.blueAccent,
                    textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  child: const Text('Get Started'),
                ),
                openBuilder: (context, _) => const LoginScreen(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}