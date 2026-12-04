import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'splash_screen.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();
  runApp(const XEarnApp());
}

class XEarnApp extends StatelessWidget {
  const XEarnApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'X Earn',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.white,
          colorScheme: ColorScheme.fromSeed(
            seedColor: kBlue,
            primary: kBlue,
            surface: Colors.white,
          ),
        ),
        home: const SplashScreen(),
      );
}
