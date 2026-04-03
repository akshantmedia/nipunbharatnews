import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdsService {
  InterstitialAd? _interstitial;

  void loadInterstitial() {
    InterstitialAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/1033173712',
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) => _interstitial = ad,
        onAdFailedToLoad: (_) => _interstitial = null,
      ),
    );
  }

  void showInterstitial() {
    _interstitial?.show();
    _interstitial = null;
  }
}
