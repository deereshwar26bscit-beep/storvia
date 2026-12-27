import 'package:flutter/material.dart';
import '../data/heritage_photos_map.dart';
import '../data/indian_culture_seed.dart';
import 'heritage_photo.dart';
import '../models/heritage_item.dart';
import '../theme/storiva_theme.dart';

/// Dedicated Home screen section showcasing traditional stories from Indian states.
class IndianCultureSection extends StatefulWidget {
  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;
  final ValueChanged<HeritageItem> onOpenStory;

  const IndianCultureSection({
    super.key,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
    required this.onOpenStory,
  });

  @override
  State<IndianCultureSection> createState() => _IndianCultureSectionState();
}

class _IndianCultureSectionState extends State<IndianCultureSection> {
  String? _selectedState;

  List<HeritageItem> get _stories {
    if (_selectedState == null) {
      return IndianCultureSeed.stateStories;
    }
    return IndianCultureSeed.stateStories
        .where((item) => item.stateName == _selectedState)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final states = IndianCultureSeed.states;
    final stories = _stories;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: StorivaTheme.terracotta.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.temple_hindu_outlined,
                size: 20,
                color: StorivaTheme.terracotta,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Indian Culture & States',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    'Traditional stories from ${states.length} states',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (_selectedState != null)
              TextButton(
                onPressed: () => setState(() => _selectedState = null),
                child: const Text('All states'),
              ),
          ],
        ),
        const SizedBox(height: 12),

        // State filter chips
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: states.length + 1,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              if (index == 0) {
                return FilterChip(
                  label: const Text('All States'),
                  selected: _selectedState == null,
                  onSelected: (_) => setState(() => _selectedState = null),
                );
              }
              final stateName = states[index - 1];
              final isSelected = _selectedState == stateName;
              return FilterChip(
                label: Text(stateName),
                selected: isSelected,
                onSelected: (_) {
                  setState(() {
                    _selectedState = isSelected ? null : stateName;
                  });
                },
              );
            },
          ),
        ),
        const SizedBox(height: 14),

        // Horizontal state story cards
        SizedBox(
          height: 274,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: stories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final item = stories[index];
              final isBookmarked = widget.bookmarkedIds.contains(item.id);
              final accent = item.category.accentColor;

              return SizedBox(
                width: 268,
                child: Card(
                  margin: EdgeInsets.zero,
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => widget.onOpenStory(item),
                    borderRadius: BorderRadius.circular(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            HeritagePhoto(
                              imageUrl: HeritagePhotosMap.urlFor(item),
                              height: 98,
                              width: double.infinity,
                              fallbackColor: accent,
                              fallbackIcon: item.category.icon,
                              enableFullScreen: false,
                              cacheWidth: 540,
                            ),
                            Positioned(
                              top: 8,
                              left: 8,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.62),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  item.stateName ?? 'India',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: StorivaTheme.antiqueGold,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 4,
                              right: 4,
                              child: Material(
                                color: Colors.black.withValues(alpha: 0.45),
                                shape: const CircleBorder(),
                                child: IconButton(
                                  visualDensity: VisualDensity.compact,
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  onPressed: () =>
                                      widget.onToggleBookmark(item.id),
                                  icon: Icon(
                                    isBookmarked
                                        ? Icons.bookmark_rounded
                                        : Icons.bookmark_border_rounded,
                                    size: 19,
                                    color: isBookmarked
                                        ? StorivaTheme.antiqueGold
                                        : Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(13),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    fontFamily: 'serif',
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Expanded(
                                  child: Text(
                                    item.summary,
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                      height: 1.35,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    Icon(
                                      item.category.icon,
                                      size: 14,
                                      color: accent,
                                    ),
                                    const SizedBox(width: 5),
                                    Expanded(
                                      child: Text(
                                        item.category.label,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            theme.textTheme.labelSmall?.copyWith(
                                          color: accent,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      '${item.readMinutes} min',
                                      style:
                                          theme.textTheme.labelSmall?.copyWith(
                                        color:
                                            theme.colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
