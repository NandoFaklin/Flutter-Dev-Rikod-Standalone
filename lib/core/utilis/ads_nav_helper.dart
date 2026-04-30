import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdsHelper {
  static RewardedAd? _rewardedAd;
  static bool _isAdLoaded = false;

  /// Load rewarded ad
  static void loadRewardedAd() {
    RewardedAd.load(
      adUnitId: 'ca-app-pub-7556071990692700/5794013076', // ganti dengan Rewarded ID kamu
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          _isAdLoaded = true;
          print('Rewarded ad loaded');
        },
        onAdFailedToLoad: (error) {
          _rewardedAd = null;
          _isAdLoaded = false;
          print('Rewarded ad failed to load: $error');
        },
      ),
    );
  }

  /// Show ad and navigate after ad completes or fails
  static Future<void> showAdAndThenNavigate(Function onComplete) async {
    // tunggu max 3 detik sampai ad siap
    int retries = 0;
    while (!_isAdLoaded && retries < 30) {
      await Future.delayed(const Duration(milliseconds: 100));
      retries++;
    }

    if (_isAdLoaded && _rewardedAd != null) {
      _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          _rewardedAd = null;
          _isAdLoaded = false;
          loadRewardedAd(); // pre-load lagi
          onComplete(); // navigasi di sini
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          ad.dispose();
          _rewardedAd = null;
          _isAdLoaded = false;
          loadRewardedAd(); // pre-load lagi
          onComplete(); // fallback navigasi
        },
      );

      // tampilkan iklan
      _rewardedAd!.show(
        onUserEarnedReward: (ad, reward) {
          print('User earned reward: ${reward.amount} ${reward.type}');
          // opsional: bisa panggil onComplete() di sini jika ingin navigasi hanya saat reward
        },
      );
    } else {
      // fallback: ad tidak siap
      print('Rewarded ad not ready, navigating directly');
      onComplete();
      loadRewardedAd();
    }
  }

  /// Dispose ad
  static void dispose() {
    _rewardedAd?.dispose();
    _rewardedAd = null;
    _isAdLoaded = false;
  }
}
