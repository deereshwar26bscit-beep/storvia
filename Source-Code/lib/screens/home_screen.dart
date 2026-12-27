import 'package:flutter/material.dart';
import '../data/heritage_seed.dart';
import '../models/heritage_item.dart';
import '../theme/storiva_theme.dart';
import '../widgets/category_card.dart';
import '../widgets/heritage_story_card.dart';
import '../widgets/indian_culture_section.dart';
import '../widgets/tamil_culture_section.dart';
import '../widgets/traditional_stories_section.dart';
import '../widgets/historical_places_section.dart';
import '../widgets/famous_personalities_section.dart';
import '../widgets/traditional_arts_section.dart';
import '../widgets/traditional_food_section.dart';
import '../widgets/cultural_story_library_section.dart';

/// Storiva Home screen featuring a cultural welcome message, interactive
/// story categories, a featured spotlight, and curated heritage stories.
class HomeScreen extends StatefulWidget {
  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;
  final VoidCallback onToggleTheme;
  final bool isDarkMode;

  const HomeScreen({
    super.key,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
    required this.onToggleTheme,
    required this.isDarkMode,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HeritageCategory? _selectedCategory;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<HeritageItem> get _filteredStories {
    final query = _searchQuery.trim().toLowerCase();
    return HeritageSeed.items.where((item) {
      if (_selectedCategory != null && item.category != _selectedCategory) {
        return false;
      }
      if (query.isEmpty) return true;
      return item.title.toLowerCase().contains(query) ||
          item.subtitle.toLowerCase().contains(query) ||
          item.region.toLowerCase().contains(query) ||
          item.era.toLowerCase().contains(query) ||
          item.summary.toLowerCase().contains(query) ||
          item.category.label.toLowerCase().contains(query);
    }).toList();
  }

  int _countForCategory(HeritageCategory category) {
    return HeritageSeed.items
        .where((item) => item.category == category)
        .length;
  }

  void _openStorySheet(HeritageItem item) {
    final theme = Theme.of(context);
    final accent = item.category.accentColor;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.78,
          minChildSize: 0.5,
          maxChildSize: 0.94,
          builder: (context, scrollController) {
            return ListView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Chip(
                      avatar: Icon(item.category.icon, size: 16, color: accent),
                      label: Text(item.category.label),
                      side: BorderSide(color: accent.withValues(alpha: 0.3)),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        item.stateName != null
                            ? '${item.stateName}, ${item.region} • ${item.yearLabel}'
                            : '${item.region} • ${item.yearLabel}',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  item.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    fontFamily: 'serif',
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item.subtitle,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                ...item.storyParagraphs.map(
                  (p) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      p,
                      style: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Cultural Highlights',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                ...item.highlights.map(
                  (h) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.auto_awesome, size: 16, color: accent),
                        const SizedBox(width: 8),
                        Expanded(child: Text(h)),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stories = _filteredStories;
    final featured = HeritageSeed.items.first;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'STORIVA',
          style: TextStyle(
            fontFamily: 'serif',
            fontWeight: FontWeight.w700,
            letterSpacing: 2.4,
          ),
        ),
        actions: [
          IconButton(
            onPressed: widget.onToggleTheme,
            icon: Icon(
              widget.isDarkMode
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
            tooltip: widget.isDarkMode ? 'Light mode' : 'Dark mode',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          // 1. Cultural Welcome Banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  StorivaTheme.deepMaroon,
                  StorivaTheme.terracotta,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: StorivaTheme.deepMaroon.withValues(alpha: 0.22),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: StorivaTheme.antiqueGold.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: StorivaTheme.antiqueGold.withValues(alpha: 0.6),
                        ),
                      ),
                      child: const Text(
                        'NAMASTE • WELCOME',
                        style: TextStyle(
                          color: StorivaTheme.antiqueGold,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.4,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${HeritageSeed.items.length} Stories',
                      style: TextStyle(
                        color: StorivaTheme.warmIvory.withValues(alpha: 0.85),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Text(
                  'Welcome to Storiva',
                  style: TextStyle(
                    color: StorivaTheme.warmIvory,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'serif',
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Journey through living traditions, sacred architecture, and timeless stories etched across human heritage.',
                  style: TextStyle(
                    color: StorivaTheme.warmIvory.withValues(alpha: 0.88),
                    fontSize: 14,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Search bar for stories by title, category, or keyword
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _searchQuery = value),
            decoration: InputDecoration(
              hintText: 'Search stories by title, category, or keyword...',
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
              fillColor: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),

          const SizedBox(height: 20),

          // 2. Cultural Story Categories Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Cultural Story Categories',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (_selectedCategory != null)
                TextButton(
                  onPressed: () => setState(() => _selectedCategory = null),
                  child: const Text('Show all'),
                ),
            ],
          ),
          const SizedBox(height: 10),

          // 3. Horizontal Category Cards
          SizedBox(
            height: 138,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: HeritageCategory.values.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final category = HeritageCategory.values[index];
                final isSelected = _selectedCategory == category;
                return CategoryCard(
                  category: category,
                  storyCount: _countForCategory(category),
                  isSelected: isSelected,
                  onTap: () {
                    setState(() {
                      _selectedCategory = isSelected ? null : category;
                    });
                  },
                );
              },
            ),
          ),

          const SizedBox(height: 24),

          // 4. Indian Culture & States Section
          IndianCultureSection(
            bookmarkedIds: widget.bookmarkedIds,
            onToggleBookmark: widget.onToggleBookmark,
            onOpenStory: _openStorySheet,
          ),

          const SizedBox(height: 24),

          // 5. Tamil Culture & Celebrations Section
          TamilCultureSection(
            bookmarkedIds: widget.bookmarkedIds,
            onToggleBookmark: widget.onToggleBookmark,
            onOpenStory: _openStorySheet,
          ),

          const SizedBox(height: 24),

          // 6. Traditional Stories (Folk Tales & Legends)
          const TraditionalStoriesSection(),

          const SizedBox(height: 24),

          // 6b. Expanded 101+ Global & Indian Cultural Story Library
          CulturalStoryLibrarySection(
            bookmarkedIds: widget.bookmarkedIds,
            onToggleBookmark: widget.onToggleBookmark,
          ),

          const SizedBox(height: 24),

          // 7. Historical Places (India's Heritage Monuments)
          const HistoricalPlacesSection(),

          const SizedBox(height: 24),

          // 8. Famous Personalities (Cultural & Historical Figures)
          const FamousPersonalitiesSection(),

          const SizedBox(height: 24),

          // 9. Traditional Arts (Bharatanatyam, Folk Dances & Handicrafts)
          const TraditionalArtsSection(),

          const SizedBox(height: 24),

          // 10. Food & Tradition (Traditional Indian Foods)
          const TraditionalFoodSection(),

          const SizedBox(height: 24),

          // 5. Featured Story Spotlight (when viewing all categories)
          if (_selectedCategory == null) ...[
            Text(
              'Featured Heritage Spotlight',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Card(
              color: theme.colorScheme.secondaryContainer.withValues(alpha: 0.45),
              child: InkWell(
                onTap: () => _openStorySheet(featured),
                borderRadius: BorderRadius.circular(16),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: featured.category.accentColor
                              .withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          featured.category.icon,
                          color: featured.category.accentColor,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${featured.region} • ${featured.yearLabel}',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: featured.category.accentColor,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              featured.title,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              featured.subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],

          // 5. Filtered Stories List
          Text(
            _selectedCategory == null
                ? 'Curated Heritage Stories'
                : '${_selectedCategory!.label} Stories',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          ...stories.map(
            (item) => HeritageStoryCard(
              item: item,
              isBookmarked: widget.bookmarkedIds.contains(item.id),
              onBookmarkToggle: () => widget.onToggleBookmark(item.id),
              onTap: () => _openStorySheet(item),
            ),
          ),
        ],
      ),
    );
  }
}
