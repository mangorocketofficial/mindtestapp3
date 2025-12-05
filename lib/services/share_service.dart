import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../models/result_model.dart';

class ShareService {
  /// Shares the test result as text
  static Future<void> shareResult({
    required ResultModel result,
    required String testTitle,
  }) async {
    try {
      final String shareText = '''
${result.shareMessage}

📊 테스트: $testTitle
🎯 결과: ${result.title}

${result.description}

✨ 특징:
${result.traits.map((trait) => '• $trait').join('\n')}

나도 테스트하기!
#성격테스트 #재미있는테스트 #${testTitle.replaceAll(' ', '')}
''';

      await Share.share(
        shareText,
        subject: '$testTitle - ${result.title}',
      );
    } catch (e) {
      debugPrint('Error sharing result: $e');
    }
  }

  /// Shares the test result with additional context
  static Future<void> shareResultWithContext({
    required ResultModel result,
    required String testTitle,
    String? additionalMessage,
  }) async {
    try {
      String shareText = result.shareMessage;

      if (additionalMessage != null && additionalMessage.isNotEmpty) {
        shareText = '$additionalMessage\n\n$shareText';
      }

      shareText += '\n\n테스트: $testTitle';
      shareText += '\n결과: ${result.title}';

      await Share.share(shareText);
    } catch (e) {
      debugPrint('Error sharing result: $e');
    }
  }

  /// Shares just the result message
  static Future<void> shareResultMessage(ResultModel result) async {
    try {
      await Share.share(result.shareMessage);
    } catch (e) {
      debugPrint('Error sharing result message: $e');
    }
  }

  /// Checks if sharing is available on the platform
  static bool isSharingAvailable() {
    // Share Plus is available on all major platforms
    return true;
  }
}
