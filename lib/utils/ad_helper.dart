import 'dart:io';

class AdHelper {
  // Test Ad Unit IDs
  // These are official Google test ad unit IDs
  // They are safe to use and won't generate revenue

  static String get bannerAdUnitId {
    if (Platform.isAndroid) {
      // Android test banner ad ID
      return 'ca-app-pub-9269435952835817/2140335372';
    } else if (Platform.isIOS) {
      // iOS test banner ad ID
      return 'ca-app-pub-9269435952835817/9372684485';
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  static String get interstitialAdUnitId {
    if (Platform.isAndroid) {
      // Android test interstitial ad ID
      return 'ca-app-pub-3940256099942544/1033173712';
    } else if (Platform.isIOS) {
      // iOS test interstitial ad ID
      return 'ca-app-pub-3940256099942544/4411468910';
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  static String get rewardedAdUnitId {
    if (Platform.isAndroid) {
      // Android test rewarded ad ID
      return 'ca-app-pub-9269435952835817/4818469604';
    } else if (Platform.isIOS) {
      // iOS test rewarded ad ID
      return 'ca-app-pub-9269435952835817/4654818072';
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  static String get appOpenAd {
    if (Platform.isAndroid) {
      // Android test rewarded ad ID
      return 'ca-app-pub-9269435952835817/9879224592';
    } else if (Platform.isIOS) {
      // iOS test rewarded ad ID
      return 'ca-app-pub-9269435952835817/2615704445';
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  // Replace these with your actual ad unit IDs when ready for production
  // static String get bannerAdUnitId {
  //   if (Platform.isAndroid) {
  //     return 'ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY';
  //   } else if (Platform.isIOS) {
  //     return 'ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY';
  //   } else {
  //     throw UnsupportedError('Unsupported platform');
  //   }
  // }
}
