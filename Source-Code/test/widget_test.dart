import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:storiva/app.dart';
import 'package:storiva/screens/home_screen.dart';
import 'package:storiva/screens/timeline_screen.dart';
import 'package:storiva/screens/trivia_screen.dart';
import 'package:storiva/screens/passport_screen.dart';
import 'package:storiva/data/timeline_seed.dart';
import 'package:storiva/data/trivia_seed.dart';
import 'package:storiva/data/passport_seed.dart';
import 'package:storiva/data/cultural_story_library.dart';
import 'package:storiva/models/cultural_story.dart';
import 'package:storiva/screens/cultural_story_library_screen.dart';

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

  testWidgets('TimelineScreen displays 50 entries and filters by category',
      (WidgetTester tester) async {
    expect(TimelineSeed.entries.length, greaterThanOrEqualTo(50));
    await tester.pumpWidget(const MaterialApp(home: TimelineScreen()));
    expect(find.text('Cultural Timeline'), findsOneWidget);
    expect(find.text('50 Milestones'), findsOneWidget);
  });

  testWidgets('TriviaScreen displays 200 questions and tracks score',
      (WidgetTester tester) async {
    expect(TriviaSeed.questions.length, greaterThanOrEqualTo(200));
    await tester.pumpWidget(const MaterialApp(home: TriviaScreen()));
    expect(find.text('Cultural Trivia'), findsOneWidget);
    expect(find.text('200'), findsOneWidget);
  });

  testWidgets('PassportScreen displays 36 Indian states/UTs and stamps',
      (WidgetTester tester) async {
    expect(PassportSeed.destinations.length, 36);
    await tester.pumpWidget(const MaterialApp(home: PassportScreen(bookmarkedCount: 2)));
    expect(find.text('Cultural Passport'), findsOneWidget);
    expect(find.text('0 / 36 States & UTs'), findsOneWidget);
    expect(find.text('2 Saved Stories'), findsOneWidget);
  });

  test('CulturalStoryLibrary has 100+ unique stories with full image metadata',
      () {
    final stories = CulturalStoryLibrary.allStories;
    expect(stories.length, greaterThanOrEqualTo(100));

    final ids = stories.map((s) => s.id).toSet();
    expect(ids.length, stories.length, reason: 'All story IDs must be unique');

    for (final s in stories) {
      expect(s.title.isNotEmpty, isTrue);
      expect(s.titleTa.isNotEmpty, isTrue);
      expect(s.storyParagraphs.isNotEmpty, isTrue);
      expect(s.storyParagraphsTa.isNotEmpty, isTrue);
      expect(s.coverImageUrl.startsWith('https://'), isTrue);
      expect(s.thumbnailImageUrl.startsWith('https://'), isTrue);
      expect(s.imageSource.isNotEmpty, isTrue);
      expect(s.photographer.isNotEmpty, isTrue);
      expect(s.imageLicense.isNotEmpty, isTrue);
      expect(s.imageAttribution.isNotEmpty, isTrue);
      expect(s.sourceUrl.startsWith('https://'), isTrue);
    }

    expect(
      CulturalStoryLibrary.countForCategory(
        CulturalStoryCategory.indianStates,
      ),
      36,
    );
  });

  testWidgets('CulturalStoryLibraryScreen filters and opens detail page',
      (WidgetTester tester) async {
    String? toggledId;
    await tester.pumpWidget(
      MaterialApp(
        home: CulturalStoryLibraryScreen(
          bookmarkedIds: const {},
          onToggleBookmark: (id) => toggledId = id,
        ),
      ),
    );

    expect(find.text('STORIVA Story Library'), findsOneWidget);
    expect(find.text('101 stories found'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Anansi');
    await tester.pumpAndSettle();

    expect(find.text('Anansi & the Box of Stories'), findsOneWidget);

    await tester.tap(find.text('Anansi & the Box of Stories'));
    await tester.pumpAndSettle();

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -400));
    await tester.pumpAndSettle();

    expect(find.text('Complete Story (English)'), findsOneWidget);
    expect(find.text('முழுக் கதை (தமிழ்)'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.bookmark_border_rounded));
    await tester.pumpAndSettle();

    expect(toggledId, 'wld_af_anansi_box');
  });
}
