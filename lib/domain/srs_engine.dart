import '../core/models/enums.dart';
import '../core/models/learning_entry.dart';

/// Lightweight SM-2 spaced repetition engine.
class SrsEngine {
  const SrsEngine._();

  static ReviewStateSnapshot calculateNextReview({
    required ReviewStateSnapshot current,
    required ReviewRating rating,
    DateTime? now,
  }) {
    final timestamp = now ?? DateTime.now();
    var easeFactor = current.easeFactor;
    var repetitions = current.repetitions;
    var intervalDays = current.intervalDays;
    MasteryStatus status;

    switch (rating) {
      case ReviewRating.hard:
        repetitions = 0;
        intervalDays = 1;
        easeFactor = (easeFactor - 0.2).clamp(1.3, 3.0);
        status = MasteryStatus.learning;
      case ReviewRating.good:
        repetitions += 1;
        if (repetitions == 1) {
          intervalDays = 1;
        } else if (repetitions == 2) {
          intervalDays = 4;
        } else {
          intervalDays = (intervalDays * easeFactor).round().clamp(4, 180);
        }
        status =
            repetitions >= 3 ? MasteryStatus.mastered : MasteryStatus.learning;
      case ReviewRating.easy:
        repetitions += 1;
        easeFactor = (easeFactor + 0.15).clamp(1.3, 3.0);
        if (repetitions == 1) {
          intervalDays = 3;
        } else if (repetitions == 2) {
          intervalDays = 7;
        } else {
          intervalDays =
              (intervalDays * easeFactor * 1.25).round().clamp(7, 365);
        }
        status = MasteryStatus.mastered;
    }

    return ReviewStateSnapshot(
      itemId: current.itemId,
      masteryStatus: status,
      easeFactor: double.parse(easeFactor.toStringAsFixed(2)),
      intervalDays: intervalDays,
      repetitions: repetitions,
      lastReviewedAt: timestamp,
      nextReviewAt: timestamp.add(Duration(days: intervalDays)),
    );
  }
}
