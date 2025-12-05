import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../providers/home_provider.dart';
import '../widgets/test_card.dart';
import '../widgets/rewarded_ad_dialog.dart';
import '../utils/constants.dart';
import '../utils/ad_helper.dart';
import 'test_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late PageController _pageController;
  BannerAd? _bannerAd;
  bool _isBannerAdReady = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    // Load tests when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeProvider>().loadTests();
    });

    // Load banner ad
    _loadBannerAd();
  }

  void _loadBannerAd() {
    _bannerAd = BannerAd(
      adUnitId: AdHelper.bannerAdUnitId,
      request: const AdRequest(),
      size: AdSize.banner,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          setState(() {
            _isBannerAdReady = true;
          });
        },
        onAdFailedToLoad: (ad, error) {
          print('Failed to load banner ad: $error');
          _isBannerAdReady = false;
          ad.dispose();
        },
      ),
    );

    _bannerAd?.load();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _bannerAd?.dispose();
    super.dispose();
  }

  void _startTest(String testId, int testIndex) {
    // For the first card (index 0), navigate directly
    if (testIndex == 0) {
      _navigateToTest(testId);
      return;
    }

    // For second and third cards (index >= 1), show rewarded ad dialog
    RewardedAdDialog.showAdConfirmationDialog(
      context: context,
      onAdComplete: () {
        _navigateToTest(testId);
      },
    );
  }

  void _navigateToTest(String testId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TestScreen(testId: testId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: Consumer<HomeProvider>(
          builder: (context, homeProvider, child) {
            if (homeProvider.isLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (homeProvider.error != null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.red.shade300,
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),
                    Text(
                      '테스트를 불러올 수 없습니다',
                      style: AppConstants.titleMedium,
                    ),
                    const SizedBox(height: AppConstants.paddingSmall),
                    Text(
                      homeProvider.error!,
                      style: AppConstants.bodySmall.copyWith(
                        color: Colors.grey.shade600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppConstants.paddingLarge),
                    ElevatedButton(
                      onPressed: () => homeProvider.refreshTests(),
                      child: const Text('다시 시도'),
                    ),
                  ],
                ),
              );
            }

            if (!homeProvider.hasTests) {
              return const Center(
                child: Text('사용 가능한 테스트가 없습니다'),
              );
            }

            return Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(AppConstants.paddingLarge),
                  child: Column(
                    children: [
                      Text(
                        '성격 테스트',
                        style: AppConstants.titleLarge.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: AppConstants.paddingSmall),
                      Text(
                        '재미있는 테스트로 나를 알아보세요!',
                        style: AppConstants.bodyMedium.copyWith(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),

                // Test cards
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: homeProvider.tests.length,
                    onPageChanged: (index) {
                      homeProvider.setCurrentTestIndex(index);
                    },
                    itemBuilder: (context, index) {
                      final test = homeProvider.tests[index];
                      final gradientColors = AppConstants.getGradientByTestId(
                        test.testInfo.id,
                      );

                      return TestCard(
                        testInfo: test.testInfo,
                        gradientColors: gradientColors,
                        onTap: () => _startTest(test.testInfo.id, index),
                      );
                    },
                  ),
                ),

                // Page indicators
                if (homeProvider.tests.length > 1)
                  Padding(
                    padding: const EdgeInsets.all(AppConstants.paddingLarge),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        homeProvider.tests.length,
                        (index) => Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: AppConstants.paddingSmall / 2,
                          ),
                          width: index == homeProvider.currentTestIndex
                              ? 24
                              : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: index == homeProvider.currentTestIndex
                                ? Theme.of(context).primaryColor
                                : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  ),

                // Banner Ad
                if (_isBannerAdReady && _bannerAd != null)
                  Container(
                    alignment: Alignment.center,
                    width: _bannerAd!.size.width.toDouble(),
                    height: _bannerAd!.size.height.toDouble(),
                    child: AdWidget(ad: _bannerAd!),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
