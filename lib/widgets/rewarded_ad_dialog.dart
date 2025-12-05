import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../utils/ad_helper.dart';

class RewardedAdDialog {
  static RewardedAd? _rewardedAd;
  static bool _isAdLoaded = false;

  // Load the rewarded ad
  static void loadAd({VoidCallback? onAdLoaded}) {
    RewardedAd.load(
      adUnitId: AdHelper.rewardedAdUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          _isAdLoaded = true;
          onAdLoaded?.call();
          print('Rewarded ad loaded successfully');
        },
        onAdFailedToLoad: (error) {
          _isAdLoaded = false;
          _rewardedAd = null;
          print('Failed to load rewarded ad: $error');
        },
      ),
    );
  }

  // Show the confirmation dialog
  static Future<void> showAdConfirmationDialog({
    required BuildContext context,
    required VoidCallback onAdComplete,
  }) async {
    // Pre-load the ad
    loadAd();

    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            '광고 시청',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
            textAlign: TextAlign.center,
          ),
          content: const Text(
            '심리테스트를 시작하기 위해서 광고를 시청하시겠습니까?',
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
          actionsAlignment: MainAxisAlignment.spaceEvenly,
          actions: [
            // "아니오" button
            OutlinedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
              },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                side: BorderSide(
                  color: Colors.grey.shade400,
                  width: 1.5,
                ),
              ),
              child: const Text(
                '아니오',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            // "네, 시청하기" button
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(true);
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                '네, 시청하기',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );

    // If user clicked "네, 시청하기"
    if (result == true && context.mounted) {
      await _showRewardedAd(
        context: context,
        onAdComplete: onAdComplete,
      );
    }
  }

  // Show the rewarded ad
  static Future<void> _showRewardedAd({
    required BuildContext context,
    required VoidCallback onAdComplete,
  }) async {
    // If ad is not loaded, navigate directly
    if (!_isAdLoaded || _rewardedAd == null) {
      print('Ad not loaded, navigating directly');
      onAdComplete();
      return;
    }

    // Set up full screen content callback
    _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (ad) {
        print('Rewarded ad showed full screen content');
      },
      onAdDismissedFullScreenContent: (ad) {
        print('Rewarded ad dismissed');
        ad.dispose();
        _rewardedAd = null;
        _isAdLoaded = false;
        // Navigate after ad is dismissed
        onAdComplete();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        print('Failed to show rewarded ad: $error');
        ad.dispose();
        _rewardedAd = null;
        _isAdLoaded = false;
        // Navigate even if ad fails to show
        onAdComplete();
      },
    );

    // Show the ad
    await _rewardedAd!.show(
      onUserEarnedReward: (ad, reward) {
        print('User earned reward: ${reward.amount} ${reward.type}');
      },
    );
  }

  // Dispose the ad when not needed
  static void dispose() {
    _rewardedAd?.dispose();
    _rewardedAd = null;
    _isAdLoaded = false;
  }
}
