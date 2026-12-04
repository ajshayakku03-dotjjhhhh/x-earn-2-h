import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const DashboardScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) => const Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              LogoTile(size: 96),
              SizedBox(height: 20),
              Text('X Earn',
                  style: TextStyle(
                      color: kBlack, fontSize: 32, fontWeight: FontWeight.w800)),
              SizedBox(height: 6),
              Text('Watch ads. Earn X Coin.',
                  style: TextStyle(color: kBlue, fontSize: 15)),
            ],
          ),
        ),
      );
}
