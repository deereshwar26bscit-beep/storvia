import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:storiva/app.dart';
import 'package:storiva/screens/home_screen.dart';

void main() {
  testWidgets('Splash screen displays Storiva branding and transitions to Home',
      (WidgetTester tester) async {
    await tester.pumpWidget(const StorivaApp());

    expect(find.text('STORIVA'), findsOneWidget);
    expect(find.text('CULTURE & HERITAGE'), findsOneWidget);
    expect(find.text('Stories Etched in Time'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Storiva'), findsOneWidget);
    expect(find.text('Cultural Story Categories'), findsOneWidget);
  });

  testWidgets('HomeScreen filters stories by cultural category',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(
          bookmarkedIds: const {},
          onToggleBookmark: (_) {},
          onToggleTheme: () {},
          isDarkMode: false,
        ),
      ),
    );

    expect(find.text('Welcome to Storiva'), findsOneWidget);
    expect(find.text('Monuments'), findsWidgets);
    expect(find.text('Living Traditions'), findsWidgets);
    expect(find.text('Festivals'), findsWidgets);
    expect(find.text('Artisanal Crafts'), findsWidgets);
    expect(find.text('Oral Histories'), findsWidgets);

    await tester.tap(find.text('Artisanal Crafts').first);
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Artisanal Crafts Stories'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Artisanal Crafts Stories'), findsOneWidget);
    expect(find.text('Kintsugi: Beauty in Repair'), findsOneWidget);
  });

  testWidgets('IndianCultureSection displays and filters stories by state',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(
          bookmarkedIds: const {},
          onToggleBookmark: (_) {},
          onToggleTheme: () {},
          isDarkMode: false,
        ),
      ),
    );

    expect(find.text('Indian Culture & States'), findsOneWidget);
    expect(find.text('Rajasthan'), findsWidgets);
    expect(find.text('Kerala'), findsWidgets);

    await tester.tap(find.text('Kerala').first);
    await tester.pumpAndSettle();

    expect(find.text('Theyyam: Living Gods of Malabar'), findsOneWidget);
    expect(find.text('The Phad Scrolls of Bhilwara'), findsNothing);
  });

  testWidgets('TamilCultureSection displays Diwali, Pongal, Onam and filters',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(
          bookmarkedIds: const {},
          onToggleBookmark: (_) {},
          onToggleTheme: () {},
          isDarkMode: false,
        ),
      ),
    );

    await tester.scrollUntilVisible(
      find.text('Tamil Culture & Celebrations'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Tamil Culture & Celebrations'), findsOneWidget);
    expect(find.text('Pongal'), findsWidgets);
    expect(find.text('Deepavali'), findsWidgets);
    expect(find.text('Onam'), findsWidgets);

    final pongalChip = find.text('Pongal').first;
    await tester.ensureVisible(pongalChip);
    await tester.pumpAndSettle();
    await tester.tap(pongalChip);
    await tester.pumpAndSettle();

    expect(find.text('Pongal: The Harvest Thanksgiving'), findsOneWidget);
    expect(find.text('Onam: Harvest & Floral Welcome'), findsNothing);
  });

  testWidgets('Search bar filters stories and clears query',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(
          bookmarkedIds: const {},
          onToggleBookmark: (_) {},
          onToggleTheme: () {},
          isDarkMode: false,
        ),
      ),
    );

    final searchField = find.byType(TextField);
    expect(searchField, findsOneWidget);

    await tester.enterText(searchField, 'Kintsugi');
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Kintsugi: Beauty in Repair'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Kintsugi: Beauty in Repair'), findsWidgets);

    await tester.scrollUntilVisible(
      searchField,
      -300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.close_rounded), findsNothing);
  });

  testWidgets('Bookmark button triggers onToggleBookmark callback',
      (WidgetTester tester) async {
    String? toggledId;
    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(
          bookmarkedIds: const {},
          onToggleBookmark: (id) => toggledId = id,
          onToggleTheme: () {},
          isDarkMode: false,
        ),
      ),
    );

    final bookmarkBtn = find.byIcon(Icons.bookmark_border_rounded).first;
    await tester.ensureVisible(bookmarkBtn);
    await tester.pumpAndSettle();
    await tester.tap(bookmarkBtn);
    await tester.pumpAndSettle();

    expect(toggledId, isNotNull);
  });
}
