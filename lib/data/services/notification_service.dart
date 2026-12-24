import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../../core/models/enums.dart';
import '../../core/models/learning_entry.dart';
import '../../core/models/user_settings.dart';

/// Manages local scheduled notifications for both Daily Digest and Spaced Drip,
/// staying cleanly within iOS's 64 pending local notification limit.
class NotificationService {
  NotificationService([FlutterLocalNotificationsPlugin? plugin])
      : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  static const int _digestNotificationId = 1000;
  static const int _dripBaseId = 2000;
  static const int _maxDripSlots = 30;

  Future<void> initialize() async {
    if (_initialized) return;
    tz.initializeTimeZones();
    try {
      const androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');
      const darwinSettings = DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );
      const initSettings = InitializationSettings(
        android: androidSettings,
        iOS: darwinSettings,
      );
      await _plugin.initialize(settings: initSettings);
    } catch (_) {
      // Safe no-op on non-mobile test environments
    }
    _initialized = true;
  }

  /// Pure helper for unit-testing drip schedule time computation.
  static List<DateTime> computeDripSchedule({
    required DateTime baseDate,
    required int count,
    required int startHour,
    required int endHour,
  }) {
    final safeCount = count.clamp(1, _maxDripSlots);
    final safeStart = startHour.clamp(0, 22);
    final safeEnd = endHour <= safeStart ? safeStart + 1 : endHour.clamp(1, 23);

    final startMinutes = safeStart * 60;
    final endMinutes = safeEnd * 60;
    final span = endMinutes - startMinutes;

    if (safeCount == 1) {
      return [
        DateTime(baseDate.year, baseDate.month, baseDate.day, safeStart, 0),
      ];
    }

    final step = span / (safeCount - 1);
    return List<DateTime>.generate(safeCount, (i) {
      final totalMinutes = (startMinutes + (step * i)).round();
      final hour = (totalMinutes ~/ 60).clamp(0, 23);
      final minute = totalMinutes % 60;
      return DateTime(baseDate.year, baseDate.month, baseDate.day, hour, minute);
    });
  }

  Future<void> rescheduleAll({
    required UserSettings settings,
    List<LearningEntry> todayEntries = const [],
  }) async {
    await initialize();
    try {
      await _plugin.cancelAll();
      if (!settings.notificationsEnabled) return;

      const details = NotificationDetails(
        android: AndroidNotificationDetails(
          'daily_lingo_push',
          '每日實用會話推送',
          channelDescription: '每日實用英語會話學習提醒與分散推送',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
        iOS: DarwinNotificationDetails(),
      );

      final now = tz.TZDateTime.now(tz.local);

      if (settings.pushMode == PushMode.dailyDigest) {
        var scheduled = tz.TZDateTime(
          tz.local,
          now.year,
          now.month,
          now.day,
          settings.digestHour,
          settings.digestMinute,
        );
        if (scheduled.isBefore(now)) {
          scheduled = scheduled.add(const Duration(days: 1));
        }

        await _plugin.zonedSchedule(
          id: _digestNotificationId,
          title: 'Daily Lingo 今日實用會話已就緒',
          body: '今天為你準備了 ${settings.dailyPushCount} 則實用會話，花幾分鐘輕鬆吸收吧！',
          scheduledDate: scheduled,
          notificationDetails: details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          matchDateTimeComponents: DateTimeComponents.time,
        );
      } else {
        final slots = computeDripSchedule(
          baseDate: DateTime(now.year, now.month, now.day),
          count: settings.dailyPushCount,
          startHour: settings.dripStartHour,
          endHour: settings.dripEndHour,
        );

        for (var i = 0; i < slots.length; i++) {
          final slot = slots[i];
          var scheduled = tz.TZDateTime(
            tz.local,
            slot.year,
            slot.month,
            slot.day,
            slot.hour,
            slot.minute,
          );
          if (scheduled.isBefore(now)) {
            scheduled = scheduled.add(const Duration(days: 1));
          }

          final entry = i < todayEntries.length ? todayEntries[i] : null;
          final title = entry != null
              ? entry.phrase
              : 'Daily Lingo 會話小卡 (${i + 1}/${slots.length})';
          final body = entry != null
              ? '${entry.zhMeaning} — ${entry.context.label}'
              : '點開查看本時段的實用英語會話與對話用例';

          await _plugin.zonedSchedule(
            id: _dripBaseId + i,
            title: title,
            body: body,
            scheduledDate: scheduled,
            notificationDetails: details,
            androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
            matchDateTimeComponents: DateTimeComponents.time,
          );
        }
      }
    } catch (_) {
      // Safe no-op when notifications are unavailable in test/desktop host
    }
  }
}
