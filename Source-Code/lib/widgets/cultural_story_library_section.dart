import 'package:flutter/material.dart';
import '../data/cultural_story_library.dart';
import '../models/cultural_story.dart';
import '../screens/cultural_story_detail_screen.dart';
import '../screens/cultural_story_library_screen.dart';
import '../theme/storiva_theme.dart';
import 'cultural_story_card.dart';

/// HomeScreen showcase for the expanded 101+ bilingual cultural story library.
class CulturalStoryLibrarySection extends StatelessWidget {
  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;

  const CulturalStoryLibrarySection({
    super.key,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
  });

  void _openLibrary(BuildContext context, [CulturalStoryCategory? category]) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CulturalStoryLibraryScreen(
          bookmarkedIds: bookmarkedIds,
          onToggleBookmark: onToggleBookmark,
          initialCategory: category,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Pick 8 varied featured stories across all 4 categories
    final featured = <CulturalStory>[
      ...CulturalStoryLibrary.filter(
        category: CulturalStoryCategory.indianTraditional,
      ).take(2),
      ...CulturalStoryLibrary.filter(
        category: CulturalStoryCategory.tamilCultural,
      ).take(2),
      ...CulturalStoryLibrary.filter(
        category: CulturalStoryCategory.indianStates,
      ).take(2),
      ...CulturalStoryLibrary.filter(
        category: CulturalStoryCategory.worldFolklore,
      ).take(2),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Global & Indian Story Library',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontFamily: 'serif',
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${CulturalStoryLibrary.allStories.length} bilingual stories • Every Story Has a Soul.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: () => _openLibrary(context),
              child: const Text('Explore all'),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Quick Category Launchers
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final cat in CulturalStoryCategory.values) ...[
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ActionChip(
                    avatar: Icon(cat.icon, size: 16, color: cat.accentColor),
                    label: Text(
                      '${cat.label} (${CulturalStoryLibrary.countForCategory(cat)})',
                    ),
                    onPressed: () => _openLibrary(context, cat),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Featured Horizontal Shelf
        SizedBox(
          height: 266,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: featured.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final story = featured[index];
              final isBookmarked = bookmarkedIds.contains(story.id);
              return CulturalStoryCard(
                width: 260,
                story: story,
                isBookmarked: isBookmarked,
                onToggleBookmark: () => onToggleBookmark(story.id),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => CulturalStoryDetailScreen(
                        story: story,
                        isBookmarked: isBookmarked,
                        onToggleBookmark: () => onToggleBookmark(story.id),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: StorivaTheme.terracotta,
              side: const BorderSide(color: StorivaTheme.terracotta),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: () => _openLibrary(context),
            icon: const Icon(Icons.auto_stories_rounded),
            label: Text(
              'Browse All ${CulturalStoryLibrary.allStories.length} Cultural Stories',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ],
    );
  }
}
