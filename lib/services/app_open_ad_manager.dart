import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../utils/ad_helper.dart';

class AppOpenAdManager {
  AppOpenAd? _appOpenAd;
  bool _isAdLoaded = false;
  bool _isShowingAd = false;

  // Load the app open ad
  void loadAd({
    VoidCallback? onAdLoaded,
    VoidCallback? onAdFailedToLoad,
  }) {
    AppOpenAd.load(
      adUnitId: AdHelper.appOpenAd,
      request: const AdRequest(),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) {
          print('App open ad loaded');
          _appOpenAd = ad;
          _isAdLoaded = true;
          onAdLoaded?.call();
        },
        onAdFailedToLoad: (error) {
          print('Failed to load app open ad: $error');
          _isAdLoaded = false;
          _appOpenAd = null;
          onAdFailedToLoad?.call();
        },
      ),
    );
  }

  // Show the app open ad
  void showAdIfAvailable({
    required VoidCallback onAdDismissed,
  }) {
    // If ad is not loaded or already showing, call callback immediately
    if (!_isAdLoaded || _appOpenAd == null || _isShowingAd) {
      print('Ad not ready or already showing, skipping');
      onAdDismissed();
      return;
    }

    // Set up full screen content callback
    _appOpenAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (ad) {
        print('App open ad showed full screen content');
        _isShowingAd = true;
      },
      onAdDismissedFullScreenContent: (ad) {
        print('App open ad dismissed');
        _isShowingAd = false;
        ad.dispose();
        _appOpenAd = null;
        _isAdLoaded = false;
        onAdDismissed();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        print('Failed to show app open ad: $error');
        _isShowingAd = false;
        ad.dispose();
        _appOpenAd = null;
        _isAdLoaded = false;
        onAdDismissed();
      },
    );

    // Show the ad
    _appOpenAd!.show();
  }

  // Dispose the ad
  void dispose() {
    _appOpenAd?.dispose();
    _appOpenAd = null;
    _isAdLoaded = false;
  }
}
