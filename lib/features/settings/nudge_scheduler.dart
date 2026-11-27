import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/settings_repository.dart';
import '../../core/notifications/report_notifier.dart';
import '../reading/book_progress.dart';
import '../reading/reading_logic.dart';
import '../reading/reading_repository.dart';
import '../sleep/sleep_repository.dart';
import 'nudges.dart';

/// Keeps the evening reading and sleep nudges planned [nudgeHorizonDays]
/// ahead, at the times and targets in the settings. Any change to books, sessions, quotes, sleep or settings replans
/// them, and so does coming back to the app (so a new day is picked up).
final nudgeSchedulerProvider = Provider<void>((ref) {
  final listener = AppLifecycleListener(onResume: ref.invalidateSelf);
  ref.onDispose(listener.dispose);

  final settings = ref.watch(settingsProvider).value;
  final books = ref.watch(booksProvider).value;
  final sessions = ref.watch(readingSessionsProvider).value;
  final notes = ref.watch(readingNotesProvider).value;
  final sleep = ref.watch(sleepListProvider).value;
  if (settings == null ||
      books == null ||
      sessions == null ||
      notes == null ||
      sleep == null) {
    return;
  }
  final now = DateTime.now();
  final byId = {for (final b in books) b.id: b};

  // The book you read last that's still open, else one marked as reading.
  String? current;
  for (final s in sessions) {
    final b = byId[s.bookId];
    if (b != null &&
        b.status != BookStatus.finished.name &&
        b.status != BookStatus.abandoned.name) {
      current = b.title;
      break;
    }
  }
  current ??= books
      .where((b) => b.status == BookStatus.reading.name)
      .firstOrNull
      ?.title;

  final plan = [
    if (settings.readNudgeEnabled)
      ...planReadNudges(
        now: now,
        sessions: sessionStats(sessions, now),
        quotes: [
          for (final n in notes)
            if (n.isQuote && byId[n.bookId] != null)
              (
                text: n.body,
                book: byId[n.bookId]!.title,
                author: byId[n.bookId]!.author,
              ),
        ],
        currentBook: current,
        atMinutes: settings.readNudgeMinutes,
        pageGoal: settings.readNudgePages,
        minuteGoal: settings.readNudgeGoalMinutes,
      ),
    if (settings.sleepNudgeEnabled)
      ...planSleepNudges(
        now: now,
        nights: [
          for (final s in sleep)
            if (s.wakeAt != null) (sleepAt: s.sleepAt, wakeAt: s.wakeAt!),
        ],
        goalMinutes: settings.sleepGoalMinutes,
        targetBedtimeMinutes: settings.targetBedtimeMinutes,
        atMinutes: settings.sleepNudgeMinutes,
      ),
  ];
  final notifier = ref.read(reportNotifierProvider);
  unawaited(() async {
    await notifier.cancelRange(readNudgeIdBase, nudgeIdEnd);
    for (final n in plan) {
      await notifier.scheduleNudge(
        id: n.id,
        when: n.when,
        title: n.title,
        body: n.body,
        route: n.route,
      );
    }
  }());
});
