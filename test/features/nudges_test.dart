import 'package:events_tracker/features/reading/reading_stats.dart';
import 'package:events_tracker/features/settings/nudges.dart';
import 'package:flutter_test/flutter_test.dart';

SessionStat _read(DateTime start, {int pages = 0, int minutes = 0}) =>
    SessionStat(
      start: start,
      duration: Duration(minutes: minutes),
      pages: pages,
    );

const _quotes = <SavedQuote>[
  (text: 'So it goes.', book: 'Slaughterhouse-Five', author: 'Vonnegut'),
  (text: 'Fear is the mind-killer.', book: 'Dune', author: ''),
];

void main() {
  // 10 Nov 2026, 9 AM: today's 7 PM and 8 PM are still ahead.
  final now = DateTime(2026, 11, 10, 9);

  group('reading nudges', () {
    test('fire at 7 PM every day for the whole horizon', () {
      final plan = planReadNudges(now: now, sessions: [], quotes: _quotes);
      expect(plan, hasLength(nudgeHorizonDays));
      expect(plan.first.when, DateTime(2026, 11, 10, 19));
      expect(plan[1].when, DateTime(2026, 11, 11, 19));
      expect(plan.map((n) => n.id).toSet(), hasLength(nudgeHorizonDays));
      expect(plan.every((n) => n.id >= readNudgeIdBase), isTrue);
      expect(plan.every((n) => n.id < sleepNudgeIdBase), isTrue);
    });

    test('skip today once 7 PM has passed', () {
      final late = DateTime(2026, 11, 10, 19, 30);
      final plan = planReadNudges(now: late, sessions: [], quotes: _quotes);
      expect(plan.first.when, DateTime(2026, 11, 11, 19));
    });

    test('20 pages or an hour the day before earns a quote', () {
      for (final s in [
        _read(DateTime(2026, 11, 9, 21), pages: 20, minutes: 10),
        _read(DateTime(2026, 11, 9, 21), pages: 3, minutes: 60),
      ]) {
        final today = planReadNudges(
          now: now,
          sessions: [s],
          quotes: _quotes,
        ).first;
        expect(today.body, anyOf(contains('So it goes.'), contains('Dune')));
      }
    });

    test('short reading gets a nudge naming what was read and the book', () {
      final plan = planReadNudges(
        now: now,
        sessions: [_read(DateTime(2026, 11, 9, 21), pages: 19, minutes: 59)],
        quotes: _quotes,
        currentBook: 'Dune',
      );
      final body = plan.first.body;
      expect(body, isNot(contains('“')));
      expect(body, anyOf(contains('19 pages'), contains('Dune')));
    });

    test('the message changes from day to day', () {
      final plan = planReadNudges(
        now: now,
        sessions: [],
        quotes: _quotes,
        currentBook: 'Dune',
      );
      for (var i = 1; i < plan.length; i++) {
        expect(plan[i].title, isNot(plan[i - 1].title));
      }
    });

    test('custom time and targets are used', () {
      final plan = planReadNudges(
        now: now,
        sessions: [_read(DateTime(2026, 11, 9, 21), pages: 25, minutes: 40)],
        quotes: _quotes,
        atMinutes: 21 * 60 + 30,
        pageGoal: 30,
        minuteGoal: 45,
      );
      expect(plan.first.when, DateTime(2026, 11, 10, 21, 30));
      // 25 pages / 40 min misses 30 pages / 45 min, so no quote.
      expect(plan.first.body, isNot(contains('“')));
    });

    test('a hit with no saved quotes still congratulates', () {
      final plan = planReadNudges(
        now: now,
        sessions: [_read(DateTime(2026, 11, 9, 21), pages: 30)],
        quotes: const [],
      );
      expect(plan.first.title, 'Nice reading yesterday');
    });

    test('counts days in a row under the goal', () {
      final plan = planReadNudges(
        now: now,
        sessions: [_read(DateTime(2026, 11, 6, 21), pages: 40)],
        quotes: _quotes,
      );
      // 7, 8 and 9 Nov were all missed.
      expect(plan.first.body, contains('3 days'));
    });
  });

  group('sleep nudges', () {
    const goal = 8 * 60;
    const bedtime = 23 * 60;

    test('8 PM nudge when last night fell short', () {
      final plan = planSleepNudges(
        now: now,
        nights: [
          (
            sleepAt: DateTime(2026, 11, 9, 23),
            wakeAt: DateTime(2026, 11, 10, 5, 30),
          ),
        ],
        goalMinutes: goal,
        targetBedtimeMinutes: bedtime,
      );
      final today = plan.first;
      expect(today.when, DateTime(2026, 11, 10, 20));
      expect(today.id, greaterThanOrEqualTo(sleepNudgeIdBase));
      expect(today.id, lessThan(nudgeIdEnd));
      expect(today.body, contains('6h 30m'));
      expect(today.route, '/sleep');
    });

    test('custom sleep nudge time is used', () {
      final plan = planSleepNudges(
        now: now,
        nights: const [],
        goalMinutes: goal,
        targetBedtimeMinutes: bedtime,
        atMinutes: 21 * 60,
      );
      expect(plan.first.when, DateTime(2026, 11, 10, 21));
    });

    test('nothing tonight when last night met the goal', () {
      final plan = planSleepNudges(
        now: now,
        nights: [
          (
            sleepAt: DateTime(2026, 11, 9, 22),
            wakeAt: DateTime(2026, 11, 10, 6, 30),
          ),
        ],
        goalMinutes: goal,
        targetBedtimeMinutes: bedtime,
      );
      expect(plan.first.when, DateTime(2026, 11, 11, 20));
    });

    test('nights in a row short make the message say so', () {
      final plan = planSleepNudges(
        now: now,
        nights: const [],
        goalMinutes: goal,
        targetBedtimeMinutes: bedtime,
      );
      expect(plan, hasLength(nudgeHorizonDays));
      expect(plan.first.body, contains('No sleep logged'));
      expect(plan.first.body, contains('nights in a row'));
    });
  });
}
