import 'package:flutter/material.dart';

const kBlue = Color(0xFF1E6BFF);
const kBlack = Colors.black;
const kLine = Color(0xFFE3E8F0);

/// Placeholder logo. When you send the real logo, swap this for Image.asset.
class LogoTile extends StatelessWidget {
  const LogoTile({super.key, this.size = 56});
  final double size;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: kBlue,
          borderRadius: BorderRadius.circular(size * 0.28),
        ),
        child: Text('X',
            style: TextStyle(
                color: Colors.white,
                fontSize: size * 0.55,
                fontWeight: FontWeight.w800)),
      );
}

class CoinBadge extends StatelessWidget {
  const CoinBadge({super.key, this.size = 36});
  final double size;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
        child: Text('X',
            style: TextStyle(
                color: kBlue, fontSize: size * 0.5, fontWeight: FontWeight.w900)),
      );
}
