/// Stub AdService — ads removed to eliminate Firebase/Google dependency.
class AdService {
  bool get hasBanner => false;
  bool get hasInterstitial => false;

  Future<void> initialize() async {}

  void loadBannerAd() {}

  void loadInterstitialAd() {}

  Future<void> showInterstitialAd() async {}

  void dispose() {}
}
