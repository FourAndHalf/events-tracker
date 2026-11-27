import 'dart:convert';

import 'package:drift/drift.dart' show ValueSerializer;

import '../../core/db/app_database.dart';

const backupFormat = 'events-tracker-backup';
const backupVersion = 1;

class BackupData {
  const BackupData({
    required this.settings,
    required this.sleepSessions,
    required this.categories,
    required this.expenses,
    this.stocks = const [],
    this.trades = const [],
    this.snapshots = const [],
    this.books = const [],
    this.readingSessions = const [],
    this.readingNotes = const [],
    this.memoryCategories = const [],
    this.memoryEvents = const [],
    this.memoryMedia = const [],
    this.trackers = const [],
    this.trackerEntries = const [],
    this.recurringExpenses = const [],
  });

  final Setting settings;
  final List<SleepSession> sleepSessions;
  final List<Category> categories;
  final List<Expense> expenses;
  final List<Stock> stocks;
  final List<Trade> trades;
  final List<WeeklySnapshot> snapshots;
  final List<Book> books;
  final List<ReadingSession> readingSessions;
  final List<ReadingNote> readingNotes;
  final List<MemoryCategory> memoryCategories;
  final List<MemoryEvent> memoryEvents;
  final List<MemoryMediaItem> memoryMedia;
  final List<Tracker> trackers;
  final List<TrackerEntry> trackerEntries;
  final List<RecurringExpense> recurringExpenses;
}

String backupToJson(BackupData d) =>
    const JsonEncoder.withIndent('  ').convert({
      'format': backupFormat,
      'version': backupVersion,
      'settings': d.settings.toJson(),
      'sleepSessions': [for (final r in d.sleepSessions) r.toJson()],
      'categories': [for (final r in d.categories) r.toJson()],
      'expenses': [for (final r in d.expenses) r.toJson()],
      'stocks': [for (final r in d.stocks) r.toJson()],
      'trades': [for (final r in d.trades) r.toJson()],
      'weeklySnapshots': [for (final r in d.snapshots) r.toJson()],
      'books': [for (final r in d.books) r.toJson()],
      'readingSessions': [for (final r in d.readingSessions) r.toJson()],
      'readingNotes': [for (final r in d.readingNotes) r.toJson()],
      'memoryCategories': [for (final r in d.memoryCategories) r.toJson()],
      'memoryEvents': [for (final r in d.memoryEvents) r.toJson()],
      'memoryMedia': [for (final r in d.memoryMedia) r.toJson()],
      'trackers': [for (final r in d.trackers) r.toJson()],
      'trackerEntries': [for (final r in d.trackerEntries) r.toJson()],
      'recurringExpenses': [for (final r in d.recurringExpenses) r.toJson()],
    });

/// Parses a backup file. Throws [FormatException] if it is not a valid backup.
BackupData backupFromJson(String source) {
  final Object? decoded;
  try {
    decoded = jsonDecode(source);
  } on FormatException {
    throw const FormatException('Not a JSON file');
  }
  if (decoded is! Map<String, dynamic> || decoded['format'] != backupFormat) {
    throw const FormatException('This is not a tracker backup file');
  }
  final raw = decoded;
  if (raw['version'] != backupVersion) {
    throw FormatException('Unsupported backup version ${raw['version']}');
  }
  try {
    List<T> rows<T>(String key, T Function(Map<String, dynamic>) f) => [
      // Older backups (before Investing, Reading, Memories or Trackers) simply lack these keys.
      for (final r in (raw[key] as List?) ?? const [])
        f(r as Map<String, dynamic>),
    ];
    return BackupData(
      settings: Setting.fromJson({
        'weeklyReportEnabled': true,
        'weeklyReportMinutes': 1140,
        'memoryRemindMinutes': 540,
        'onThisDayEnabled': false,
        'bedtimeReminderEnabled': false,
        'bedtimeReminderLeadMinutes': 30,
        'expenseReminderEnabled': false,
        'expenseReminderMinutes': 1260,
        'dailyPageGoal': 25,
        'readNudgeEnabled': true,
        'readNudgeMinutes': 1140,
        'readNudgePages': 20,
        'readNudgeGoalMinutes': 60,
        'sleepNudgeEnabled': true,
        'sleepNudgeMinutes': 1200,
        ...(raw['settings'] as Map<String, dynamic>),
      }),
      sleepSessions: rows('sleepSessions', SleepSession.fromJson),
      categories: rows('categories', Category.fromJson),
      expenses: rows('expenses', Expense.fromJson),
      stocks: rows('stocks', Stock.fromJson),
      trades: rows('trades', Trade.fromJson),
      snapshots: rows('weeklySnapshots', WeeklySnapshot.fromJson),
      books: rows('books', Book.fromJson),
      readingSessions: rows('readingSessions', ReadingSession.fromJson),
      readingNotes: rows('readingNotes', ReadingNote.fromJson),
      memoryCategories: rows('memoryCategories', MemoryCategory.fromJson),
      memoryEvents: rows('memoryEvents', MemoryEvent.fromJson),
      memoryMedia: rows('memoryMedia', MemoryMediaItem.fromJson),
      trackers: rows('trackers', Tracker.fromJson),
      trackerEntries: rows('trackerEntries', TrackerEntry.fromJson),
      recurringExpenses: rows('recurringExpenses', RecurringExpense.fromJson),
    );
  } on TypeError {
    throw const FormatException('Backup file is damaged');
  }
}

/// One CSV per table, keyed by file name. Dates are written as ISO-8601 text.
Map<String, String> backupToCsv(BackupData d) {
  const s = ValueSerializer.defaults(serializeDateTimeValuesAsString: true);
  return {
    'sleep_sessions.csv': _csv([
      for (final r in d.sleepSessions) r.toJson(serializer: s),
    ]),
    'categories.csv': _csv([
      for (final r in d.categories) r.toJson(serializer: s),
    ]),
    'expenses.csv': _csv([for (final r in d.expenses) r.toJson(serializer: s)]),
    'stocks.csv': _csv([for (final r in d.stocks) r.toJson(serializer: s)]),
    'trades.csv': _csv([for (final r in d.trades) r.toJson(serializer: s)]),
    'weekly_snapshots.csv': _csv([
      for (final r in d.snapshots) r.toJson(serializer: s),
    ]),
    'books.csv': _csv([for (final r in d.books) r.toJson(serializer: s)]),
    'reading_sessions.csv': _csv([
      for (final r in d.readingSessions) r.toJson(serializer: s),
    ]),
    'reading_notes.csv': _csv([
      for (final r in d.readingNotes) r.toJson(serializer: s),
    ]),
    'memory_categories.csv': _csv([
      for (final r in d.memoryCategories) r.toJson(serializer: s),
    ]),
    'memory_events.csv': _csv([
      for (final r in d.memoryEvents) r.toJson(serializer: s),
    ]),
    'memory_media.csv': _csv([
      for (final r in d.memoryMedia) r.toJson(serializer: s),
    ]),
    'trackers.csv': _csv([for (final r in d.trackers) r.toJson(serializer: s)]),
    'tracker_entries.csv': _csv([
      for (final r in d.trackerEntries) r.toJson(serializer: s),
    ]),
    'recurring_expenses.csv': _csv([
      for (final r in d.recurringExpenses) r.toJson(serializer: s),
    ]),
  };
}

String _csv(List<Map<String, dynamic>> rows) {
  if (rows.isEmpty) return '';
  final headers = rows.first.keys.toList();
  return [
    headers.join(','),
    for (final r in rows) headers.map((h) => _cell(r[h])).join(','),
  ].join('\n');
}

String _cell(Object? v) {
  if (v == null) return '';
  final s = '$v';
  return s.contains(RegExp(r'[",\n\r]')) ? '"${s.replaceAll('"', '""')}"' : s;
}
