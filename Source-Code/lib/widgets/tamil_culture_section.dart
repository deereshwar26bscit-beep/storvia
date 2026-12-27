import 'package:flutter/material.dart';
import '../data/heritage_photos_map.dart';
import '../data/tamil_culture_seed.dart';
import 'heritage_photo.dart';
import '../models/heritage_item.dart';
import '../theme/storiva_theme.dart';

/// Home screen section highlighting Tamil culture and major celebrations
/// including Pongal, Deepavali (Diwali), Onam, Karthigai Deepam, Puthandu, and Thaipusam.
class TamilCultureSection extends StatefulWidget {
  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;
  final ValueChanged<HeritageItem> onOpenStory;

  const TamilCultureSection({
    super.key,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
    required this.onOpenStory,
  });

  @override
  State<TamilCultureSection> createState() => _TamilCultureSectionState();
}

class _TamilCultureSectionState extends State<TamilCultureSection> {
  String? _selectedId;

  List<HeritageItem> get _filteredCelebrations {
    if (_selectedId == null) {
      return TamilCultureSeed.celebrations;
    }
    return TamilCultureSeed.celebrations
        .where((item) => item.id == _selectedId)
        .toList();
  }

  String _shortLabel(HeritageItem item) {
    return item.title.split(':').first.trim();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final celebrations = _filteredCelebrations;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: StorivaTheme.antiqueGold.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.wb_twilight_outlined,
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
                    'Tamil Culture & Celebrations',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    'Diwali, Pongal, Onam & timeless Tamil festivals',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (_selectedId != null)
              TextButton(
                onPressed: () => setState(() => _selectedId = null),
                child: const Text('Show all'),
              ),
          ],
        ),
        const SizedBox(height: 12),

        // Celebration Filter Chips
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: TamilCultureSeed.celebrations.length + 1,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              if (index == 0) {
                return FilterChip(
                  label: const Text('All Celebrations'),
                  selected: _selectedId == null,
                  onSelected: (_) => setState(() => _selectedId = null),
                );
              }
              final item = TamilCultureSeed.celebrations[index - 1];
              final isSelected = _selectedId == item.id;
              return FilterChip(
                label: Text(_shortLabel(item)),
                selected: isSelected,
                onSelected: (_) {
                  setState(() {
                    _selectedId = isSelected ? null : item.id;
                  });
                },
              );
            },
          ),
        ),
        const SizedBox(height: 14),

        // Celebration Cards
        SizedBox(
          height: 274,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: celebrations.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final item = celebrations[index];
              final isBookmarked = widget.bookmarkedIds.contains(item.id);
              final accent = item.category.accentColor;

              return SizedBox(
                width: 274,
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
                              right: 48,
                              child: Align(
                                alignment: Alignment.centerLeft,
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
                                    item.yearLabel,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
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
                                        ? const Color(0xFFD4AF37)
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
                                        item.highlights.first,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            theme.textTheme.labelSmall?.copyWith(
                                          color: accent,
                                          fontWeight: FontWeight.w600,
                                        ),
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
