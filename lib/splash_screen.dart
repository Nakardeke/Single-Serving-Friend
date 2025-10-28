import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:local_auth/local_auth.dart';
import 'package:single_serving_friend/home_screen.dart';
import 'package:single_serving_friend/welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _animation = Tween<double>(begin: -1.5, end: 1.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _controller.forward().then((_) => _checkLogin());
  }

  Future<void> _checkLogin() async {
    final prefs = await SharedPreferences.getInstance();
    final hasAccount = prefs.containsKey('user_name');

    if (!hasAccount) {
      if (!mounted) return;
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const WelcomeScreen()));
      return;
    }

    final localAuth = LocalAuthentication();
    final canAuthenticate = await localAuth.canCheckBiometrics || await localAuth.isDeviceSupported();

    if (!canAuthenticate) {
      if (!mounted) return;
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
      return;
    }

    try {
      final didAuthenticate = await localAuth.authenticate(
        localizedReason: 'Unlock to continue',
      );

      if (didAuthenticate && mounted) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
      } else {
        if (mounted) {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const WelcomeScreen()));
        }
      }
    } catch (e) {
      if (mounted) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const WelcomeScreen()));
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(_animation.value * MediaQuery.of(context).size.width * 0.6, 0),
              child: Image.asset(
                'assets/images/runner_coffee.gif',
                width: 120,
                height: 120,
              ),
            );
          },
        ),
      ),
    );
  }
}