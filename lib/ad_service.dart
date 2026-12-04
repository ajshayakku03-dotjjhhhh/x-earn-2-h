import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdService {
  // Google TEST rewarded ad unit IDs. Replace with your own before publishing.
  static final String _rewardedId = Platform.isAndroid
      ? 'ca-app-pub-3940256099942544/5224354917'
      : 'ca-app-pub-3940256099942544/1712485313';

  RewardedAd? _ad;
  bool _disposed = false;
  final ValueNotifier<bool> ready = ValueNotifier(false);

  void load() {
    RewardedAd.load(
      adUnitId: _rewardedId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          if (_disposed) return ad.dispose();
          _ad = ad;
          ready.value = true;
        },
        onAdFailedToLoad: (_) {
          _ad = null;
          if (_disposed) return;
          ready.value = false;
          Future.delayed(const Duration(seconds: 15), () {
            if (!_disposed) load();
          });
        },
      ),
    );
  }

  void show(VoidCallback onReward) {
    final ad = _ad;
    if (ad == null) return;
    _ad = null;
    ready.value = false;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        load();
      },
      onAdFailedToShowFullScreenContent: (ad, _) {
        ad.dispose();
        load();
      },
    );
    ad.show(onUserEarnedReward: (_, __) => onReward());
  }

  void dispose() {
    _disposed = true;
    _ad?.dispose();
    ready.dispose();
  }
}
