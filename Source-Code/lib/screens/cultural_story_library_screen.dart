import 'package:flutter/material.dart';
import '../data/cultural_story_library.dart';
import '../models/cultural_story.dart';
import '../theme/storiva_theme.dart';
import '../widgets/cultural_story_card.dart';
import 'cultural_story_detail_screen.dart';

/// Full-screen browsable library for all 101+ new bilingual cultural stories,
/// with category filter chips, search, and bookmark filtering.
class CulturalStoryLibraryScreen extends StatefulWidget {
  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;
  final CulturalStoryCategory? initialCategory;

  const CulturalStoryLibraryScreen({
    super.key,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
    this.initialCategory,
  });

  @override
  State<CulturalStoryLibraryScreen> createState() =>
      _CulturalStoryLibraryScreenState();
}

class _CulturalStoryLibraryScreenState
    extends State<CulturalStoryLibraryScreen> {
  CulturalStoryCategory? _selectedCategory;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool _onlyBookmarked = false;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleBookmark(String id) {
    setState(() {
      widget.onToggleBookmark(id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stories = CulturalStoryLibrary.filter(
      category: _selectedCategory,
      query: _searchQuery,
      onlyIds: _onlyBookmarked ? widget.bookmarkedIds : null,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'STORIVA Story Library',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
            Text(
              'Every Story Has a Soul.',
              style: TextStyle(
                fontSize: 11.5,
                color: StorivaTheme.terracotta,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Show bookmarked only',
            onPressed: () => setState(() => _onlyBookmarked = !_onlyBookmarked),
            icon: Icon(
              _onlyBookmarked
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              color: _onlyBookmarked ? StorivaTheme.antiqueGold : null,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
            child: TextField(
              controller: _searchController,
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: InputDecoration(
                hintText: 'Search 101+ stories in English or தமிழ்...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
                filled: true,
                fillColor: theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.45),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 46,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              children: [
                FilterChip(
                  selected: _selectedCategory == null,
                  label: Text('All (${CulturalStoryLibrary.allStories.length})'),
                  onSelected: (_) => setState(() => _selectedCategory = null),
                ),
                for (final cat in CulturalStoryCategory.values) ...[
                  const SizedBox(width: 8),
                  FilterChip(
                    selected: _selectedCategory == cat,
                    label: Text(
                      '${cat.label} (${CulturalStoryLibrary.countForCategory(cat)})',
                    ),
                    onSelected: (_) =>
                        setState(() => _selectedCategory = cat),
                  ),
                ],
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
            child: Row(
              children: [
                Text(
                  '${stories.length} stories found',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (_onlyBookmarked) ...[
                  const SizedBox(width: 8),
                  const Text(
                    '• Saved only',
                    style: TextStyle(
                      fontSize: 12,
                      color: StorivaTheme.terracotta,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ],
            ),
          ),
          Expanded(
            child: stories.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _onlyBookmarked
                                ? Icons.bookmark_border_rounded
                                : Icons.search_off_rounded,
                            size: 48,
                            color: theme.colorScheme.outline,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _onlyBookmarked
                                ? 'No bookmarked stories yet'
                                : 'No matching stories found',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _onlyBookmarked
                                ? 'Tap the bookmark icon on any story to save it here.'
                                : 'Try another keyword, state, or category filter.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                    itemCount: stories.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final story = stories[index];
                      final isBookmarked =
                          widget.bookmarkedIds.contains(story.id);
                      return CulturalStoryCard(
                        story: story,
                        isBookmarked: isBookmarked,
                        onToggleBookmark: () => _handleBookmark(story.id),
                        onTap: () async {
                          await Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => CulturalStoryDetailScreen(
                                story: story,
                                isBookmarked: isBookmarked,
                                onToggleBookmark: () =>
                                    _handleBookmark(story.id),
                              ),
                            ),
                          );
                          if (mounted) setState(() {});
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
