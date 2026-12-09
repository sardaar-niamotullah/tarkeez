import 'package:flutter/foundation.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ReviewService {
  final _review = InAppReview.instance;

  static const _countKey = 'review_session_count';
  static const _askedKey = 'review_last_asked';
  static const _reviewedKey = 'review_link_opened';
  static final _minSessions = kDebugMode ? 1 : 10;
  static final _minDaysBetween = kDebugMode ? 0 : 120;

  void _log(String message) {
    if (kDebugMode) debugPrint('⭐️[Review] $message');
  }

  /// Call when the user opens the review link. From then on this device is
  /// never asked for a review again, whichever account is signed in.
  Future<void> markReviewed() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_reviewedKey, true);
    _log('review link opened, this device will not be asked again');
  }

  Future<void> onSessionSaved() async {
    _log('onSessionSaved called');
    final prefs = await SharedPreferences.getInstance();

    if (prefs.getBool(_reviewedKey) ?? false) {
      _log(
        'stopped: user already used the review link, '
        "we won't bother them by asking for a review twice",
      );
      return;
    }

    final count = (prefs.getInt(_countKey) ?? 0) + 1;
    await prefs.setInt(_countKey, count);
    _log('session count = $count (need $_minSessions)');
    if (count < _minSessions) {
      _log('stopped: not enough sessions yet');
      return;
    }

    final lastMs = prefs.getInt(_askedKey);
    if (lastMs != null) {
      final days = DateTime.now()
          .difference(DateTime.fromMillisecondsSinceEpoch(lastMs))
          .inDays;
      _log('last asked $days days ago (need $_minDaysBetween)');
      if (days < _minDaysBetween) {
        _log('stopped: asked too recently');
        return;
      }
    } else {
      _log('never asked before');
    }

    final available = await _review.isAvailable();
    _log('isAvailable = $available');
    if (!available) {
      _log('stopped: store says review is not available on this device/build');
      return;
    }

    await prefs.setInt(_askedKey, DateTime.now().millisecondsSinceEpoch);
    await prefs.setInt(_countKey, 0);
    _log('calling requestReview()');
    await _review.requestReview();
    _log('requestReview() finished');
  }

  Future<void> openStoreListing() {
    _log('openStoreListing called');
    return _review.openStoreListing();
  }
}
