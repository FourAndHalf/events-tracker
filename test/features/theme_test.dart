import 'package:events_tracker/core/theme/app_theme.dart';
import 'package:events_tracker/core/theme/pearl_colors.dart';
import 'package:events_tracker/core/widgets/pearl_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('uses Paper & Ink canvas colours for the scaffold', () {
    expect(pearlLightTheme.scaffoldBackgroundColor, const Color(0xFFF4F4F1));
    expect(pearlDarkTheme.scaffoldBackgroundColor, const Color(0xFF09090A));
    expect(pearlLightTheme.colorScheme.primary, const Color(0xFF151515));
    expect(pearlDarkTheme.colorScheme.primary, const Color(0xFFF2F2EF));
  });

  test('sets Geist for words and JetBrains Mono for figures', () {
    final text = pearlLightTheme.textTheme;
    expect(text.bodyMedium?.fontFamily, 'Geist');
    expect(text.headlineMedium?.fontFamily, 'Geist');
    expect(PearlType.metricCard.fontFamily, 'JetBrainsMono');
    expect(PearlType.metricTable.fontFamily, 'JetBrainsMono');
    expect(text.displaySmall?.fontFamily, 'JetBrainsMono');
  });

  Future<BoxDecoration> moduleDecoration(
    WidgetTester tester,
    ThemeData theme,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: const Scaffold(body: Module(child: Text('x'))),
      ),
    );
    await tester.pumpAndSettle();
    final box = tester.widget<DecoratedBox>(
      find
          .descendant(
            of: find.byType(Module),
            matching: find.byType(DecoratedBox),
          )
          .first,
    );
    return box.decoration as BoxDecoration;
  }

  testWidgets('a module sits on a hairline; dark mode has no shadow', (
    tester,
  ) async {
    final light = await moduleDecoration(tester, pearlLightTheme);
    expect((light.border! as Border).top.color, PearlColors.light.hairline);
    expect(light.boxShadow, hasLength(2));

    final dark = await moduleDecoration(tester, pearlDarkTheme);
    expect(dark.boxShadow, isNull);
  });
}
