import 'package:in_app_review/in_app_review.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ReviewService {
  final _review = InAppReview.instance;

  static const _countKey = 'review_session_count';
  static const _askedKey = 'review_last_asked';
  static const _minSessions = 10;
  static const _minDaysBetween = 120;

  Future<void> onSessionSaved() async {
    final prefs = await SharedPreferences.getInstance();

    final count = (prefs.getInt(_countKey) ?? 0) + 1;
    await prefs.setInt(_countKey, count);
    if (count < _minSessions) return;

    final lastMs = prefs.getInt(_askedKey);
    if (lastMs != null) {
      final days = DateTime.now()
          .difference(DateTime.fromMillisecondsSinceEpoch(lastMs))
          .inDays;
      if (days < _minDaysBetween) return;
    }

    if (!await _review.isAvailable()) return;

    await prefs.setInt(_askedKey, DateTime.now().millisecondsSinceEpoch);
    await prefs.setInt(_countKey, 0);
    await _review.requestReview();
  }

  Future<void> openStoreListing() => _review.openStoreListing();
}
