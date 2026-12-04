import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'ad_service.dart';
import 'theme.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  static const int rewardPerAd = 10;
  final _ads = AdService();
  int _coins = 0;
  int _watched = 0;

  @override
  void initState() {
    super.initState();
    _ads.load();
    _loadSaved();
  }

  @override
  void dispose() {
    _ads.dispose();
    super.dispose();
  }

  Future<void> _loadSaved() async {
    final p = await SharedPreferences.getInstance();
    setState(() {
      _coins = p.getInt('coins') ?? 0;
      _watched = p.getInt('watched') ?? 0;
    });
  }

  Future<void> _addReward() async {
    setState(() {
      _coins += rewardPerAd;
      _watched += 1;
    });
    final p = await SharedPreferences.getInstance();
    await p.setInt('coins', _coins);
    await p.setInt('watched', _watched);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('+$rewardPerAd X Coin added')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: const Row(children: [
          LogoTile(size: 32),
          SizedBox(width: 10),
          Text('X Earn',
              style: TextStyle(
                  color: kBlack, fontSize: 20, fontWeight: FontWeight.w800)),
        ]),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Balance
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: kBlue,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Your balance',
                    style: TextStyle(color: Colors.white70, fontSize: 15)),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const CoinBadge(size: 40),
                    const SizedBox(width: 12),
                    Text('$_coins',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 44,
                            fontWeight: FontWeight.w800)),
                    const SizedBox(width: 8),
                    const Text('X Coin',
                        style: TextStyle(color: Colors.white70, fontSize: 16)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const Text('Earn X Coin',
              style: TextStyle(
                  color: kBlack, fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),

          // Watch ad
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border.all(color: kLine),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Row(children: [
                  Icon(Icons.play_circle_fill, color: kBlue, size: 40),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Watch an ad',
                            style: TextStyle(
                                color: kBlack,
                                fontSize: 17,
                                fontWeight: FontWeight.w700)),
                        SizedBox(height: 2),
                        Text('Get $rewardPerAd X Coin each time',
                            style: TextStyle(color: Colors.black54)),
                      ],
                    ),
                  ),
                ]),
                const SizedBox(height: 18),
                ValueListenableBuilder<bool>(
                  valueListenable: _ads.ready,
                  builder: (_, ready, __) => SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton(
                      onPressed: ready ? () => _ads.show(_addReward) : null,
                      style: FilledButton.styleFrom(
                        backgroundColor: kBlue,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                      child: Text(
                        ready ? 'Watch ad and earn' : 'Loading ad...',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Stats
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border.all(color: kLine),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Ads watched',
                    style: TextStyle(color: Colors.black54, fontSize: 15)),
                Text('$_watched',
                    style: const TextStyle(
                        color: kBlack, fontSize: 20, fontWeight: FontWeight.w800)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
