import 'package:intl/intl.dart';

import '../reading/reading_stats.dart';
import '../sleep/sleep_logic.dart';

/// Notification ids: reading nudges use [readNudgeIdBase] up to (not
/// including) [sleepNudgeIdBase]; sleep nudges use [sleepNudgeIdBase] up to
/// [nudgeIdEnd]. Cancelling that whole range clears every nudge.
const readNudgeIdBase = 3000;
const sleepNudgeIdBase = 3100;
const nudgeIdEnd = 3200;

/// Nudges are planned this many days ahead and replanned whenever the app
/// opens or reading / sleep data changes, so they keep going indefinitely.
const nudgeHorizonDays = 30;

/// Defaults, matching the settings columns.
const defaultReadNudgeMinutes = 19 * 60; // 7 PM
const defaultSleepNudgeMinutes = 20 * 60; // 8 PM
const defaultReadNudgePages = 20;
const defaultReadNudgeGoalMinutes = 60;

class Nudge {
  const Nudge({
    required this.id,
    required this.when,
    required this.title,
    required this.body,
    required this.route,
  });

  final int id;
  final DateTime when;
  final String title;
  final String body;
  final String route;
}

/// A saved quote and the book it came from.
typedef SavedQuote = ({String text, String book, String author});

/// A completed sleep session.
typedef Night = ({DateTime sleepAt, DateTime wakeAt});

/// Days since the epoch; picks a different message each day.
int _dayNumber(DateTime d) =>
    DateTime.utc(d.year, d.month, d.day).millisecondsSinceEpoch ~/ 86400000;

DateTime _at(DateTime day, int minutes) =>
    DateTime(day.year, day.month, day.day, minutes ~/ 60, minutes % 60);

DateTime _addDays(DateTime day, int n) =>
    DateTime(day.year, day.month, day.day + n);

/// A day counts as read if it reaches either [pageGoal] pages or
/// [minuteGoal] minutes.
bool readEnough(
  int pages,
  Duration time, {
  int pageGoal = defaultReadNudgePages,
  int minuteGoal = defaultReadNudgeGoalMinutes,
}) => pages >= pageGoal || time.inMinutes >= minuteGoal;

/// "an hour", "45 min", "1h 30m".
String _span(int minutes) => minutes == 60
    ? 'an hour'
    : minutes < 60
    ? '$minutes min'
    : formatDuration(Duration(minutes: minutes));

/// At [atMinutes] each day: a quote from your shelf if you read enough the
/// day before, otherwise a nudge that names what you read and your book.
List<Nudge> planReadNudges({
  required DateTime now,
  required Iterable<SessionStat> sessions,
  required List<SavedQuote> quotes,
  String? currentBook,
  int atMinutes = defaultReadNudgeMinutes,
  int pageGoal = defaultReadNudgePages,
  int minuteGoal = defaultReadNudgeGoalMinutes,
}) {
  final pages = pagesPerDay(sessions);
  final time = timePerDay(sessions);
  int pagesOn(DateTime d) => pages[dayOf(d)] ?? 0;
  Duration timeOn(DateTime d) => time[dayOf(d)] ?? Duration.zero;
  bool met(DateTime d) => readEnough(
    pagesOn(d),
    timeOn(d),
    pageGoal: pageGoal,
    minuteGoal: minuteGoal,
  );

  final today = dayOf(now);
  final out = <Nudge>[];
  for (var i = 0; i < nudgeHorizonDays; i++) {
    final day = _addDays(today, i);
    final when = _at(day, atMinutes);
    if (!when.isAfter(now)) continue;
    final before = _addDays(day, -1);
    final n = _dayNumber(day);
    if (met(before)) {
      if (quotes.isEmpty) {
        out.add(
          Nudge(
            id: readNudgeIdBase + i,
            when: when,
            title: 'Nice reading yesterday',
            body: 'You hit your goal. Save a quote from your book and it will show up here.',
            route: '/read',
          ),
        );
      } else {
        final q = quotes[n % quotes.length];
        final by = q.author.isEmpty ? q.book : '${q.book}, ${q.author}';
        out.add(
          Nudge(
            id: readNudgeIdBase + i,
            when: when,
            title: _readWins[n % _readWins.length],
            body: '“${q.text}”\n— $by',
            route: '/read',
          ),
        );
      }
      continue;
    }
    var missed = 1;
    while (missed < 30 && !met(_addDays(before, -missed))) {
      missed++;
    }
    final msg = _readNudge(
      n,
      pages: pagesOn(before),
      minutes: timeOn(before).inMinutes,
      missed: missed,
      book: currentBook,
      pageGoal: pageGoal,
      minuteGoal: minuteGoal,
    );
    out.add(
      Nudge(
        id: readNudgeIdBase + i,
        when: when,
        title: msg.$1,
        body: msg.$2,
        route: '/read',
      ),
    );
  }
  return out;
}

const _readWins = [
  'From your shelf',
  'You earned this one',
  'A line worth rereading',
  'Goal met yesterday',
  'Something you saved',
];

(String, String) _readNudge(
  int n, {
  required int pages,
  required int minutes,
  required int missed,
  String? book,
  required int pageGoal,
  required int minuteGoal,
}) {
  final what = book ?? 'your book';
  final span = _span(minuteGoal);
  final did = pages == 0 && minutes == 0
      ? 'You didn\'t read yesterday'
      : 'Yesterday was $pages ${pages == 1 ? 'page' : 'pages'} in $minutes min';
  final streak = missed > 1 ? ' That\'s $missed days under your goal.' : '';
  final options = <(String, String)>[
    ('Time to read', '$did.$streak Open $what for $pageGoal pages tonight.'),
    (
      '$pageGoal pages tonight?',
      '$did. Just $pageGoal pages or $span gets you back on track.$streak',
    ),
    (
      'Your book is waiting',
      '${what[0].toUpperCase()}${what.substring(1)} is right where you left it. $did.$streak',
    ),
    (
      'Put the phone down',
      'Swap the scrolling for $what. Just $span, that\'s all.$streak',
    ),
    ('Time for you', '$did.$streak Give $what the next $span.'),
    (
      'Pick up where you left off',
      '$did. A few pages now beats none at all.$streak',
    ),
    ('Reading check-in', '$did.$streak Make tonight count with $what.'),
    (
      'Don\'t break the habit',
      '$did.$streak $pageGoal pages or $span, whichever comes first.',
    ),
  ];
  return options[n % options.length];
}

/// Total time asleep across nights that ended on [day].
Duration sleptEndingOn(Iterable<Night> nights, DateTime day) {
  var total = Duration.zero;
  for (final s in nights) {
    if (dayOf(s.wakeAt) == dayOf(day)) {
      total += sleepDuration(s.sleepAt, s.wakeAt);
    }
  }
  return total;
}

/// At [atMinutes] each day: if last night (sleep that ended that morning) fell short
/// of the goal, a firm nudge to rest; nothing when the goal was met.
List<Nudge> planSleepNudges({
  required DateTime now,
  required Iterable<Night> nights,
  required int goalMinutes,
  required int targetBedtimeMinutes,
  int atMinutes = defaultSleepNudgeMinutes,
}) {
  final today = dayOf(now);
  final goal = Duration(minutes: goalMinutes);
  bool short(DateTime d) => sleptEndingOn(nights, d) < goal;
  final bedtime = DateFormat.jm().format(_at(today, targetBedtimeMinutes));

  final out = <Nudge>[];
  for (var i = 0; i < nudgeHorizonDays; i++) {
    final day = _addDays(today, i);
    final when = _at(day, atMinutes);
    if (!when.isAfter(now) || !short(day)) continue;
    var missed = 1;
    while (missed < 30 && short(_addDays(day, -missed))) {
      missed++;
    }
    final msg = _sleepNudge(
      _dayNumber(day),
      slept: sleptEndingOn(nights, day),
      goal: goal,
      missed: missed,
      bedtime: bedtime,
    );
    out.add(
      Nudge(
        id: sleepNudgeIdBase + i,
        when: when,
        title: msg.$1,
        body: msg.$2,
        route: '/sleep',
      ),
    );
  }
  return out;
}

(String, String) _sleepNudge(
  int n, {
  required Duration slept,
  required Duration goal,
  required int missed,
  required String bedtime,
}) {
  final g = formatDuration(goal);
  final last = slept == Duration.zero
      ? 'No sleep logged last night'
      : 'You slept ${formatDuration(slept)} last night, ${formatDuration(goal - slept)} short';
  final streak = missed > 1
      ? ' That\'s $missed nights in a row below $g. Your body is keeping score.'
      : '';
  final options = <(String, String)>[
    (
      'Your body needs this',
      '$last.$streak Be in bed by $bedtime tonight, no excuses.',
    ),
    (
      'Rest is not optional',
      '$last.$streak Block out $g tonight and protect it.',
    ),
    (
      'Pay back the sleep debt',
      '$last.$streak Wind down now so you\'re asleep by $bedtime.',
    ),
    (
      'Shut it down early',
      '$last.$streak Screens off, lights low, bed by $bedtime.',
    ),
    (
      'Tonight, sleep comes first',
      '$last.$streak Nothing on your list matters more than $g of rest.',
    ),
    (
      'Recover tonight',
      '$last.$streak Give your body the full $g. Start winding down now.',
    ),
    (
      'Running on empty',
      '$last.$streak Make tonight the night you catch up. Bed by $bedtime.',
    ),
    (
      'Make rest the priority',
      '$last.$streak Allocate $g to sleep tonight, then guard it.',
    ),
  ];
  return options[n % options.length];
}
