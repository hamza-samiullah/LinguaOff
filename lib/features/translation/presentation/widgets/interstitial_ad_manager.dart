import 'package:google_mobile_ads/google_mobile_ads.dart';

class InterstitialAdManager {
  static final InterstitialAdManager _instance = InterstitialAdManager._();
  static InterstitialAdManager get instance => _instance;

  InterstitialAdManager._();

  InterstitialAd? _interstitialAd;
  int _translationCount = 0;
  DateTime? _lastAdShown;

  void incrementTranslationCount() {
    _translationCount++;
    if (_translationCount >= 5) {
      _showInterstitialAd();
      _translationCount = 0;
    }
  }

  void _loadAd() {
    InterstitialAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/1033173712', // Test ID
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
        },
        onAdFailedToLoad: (error) {
          _interstitialAd = null;
        },
      ),
    );
  }

  void _showInterstitialAd() {
    final now = DateTime.now();
    if (_lastAdShown != null && now.difference(_lastAdShown!).inMinutes < 3) {
      return;
    }

    if (_interstitialAd == null) {
      _loadAd();
      return;
    }

    _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _loadAd();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _loadAd();
      },
    );

    _interstitialAd!.show();
    _lastAdShown = now;
    _interstitialAd = null;
  }

  void initialize() {
    _loadAd();
  }

  void dispose() {
    _interstitialAd?.dispose();
  }
}
