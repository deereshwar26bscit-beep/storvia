import 'package:flutter/material.dart';
import '../models/cultural_story.dart';
import '../theme/storiva_theme.dart';
import '../widgets/heritage_photo.dart';

enum _StoryLanguageView { bilingual, english, tamil }

/// Premium Story Details Screen displaying:
/// 1. Large real cover photograph (tap to view full screen)
/// 2. English and Tamil titles
/// 3. Story description
/// 4. Complete English story
/// 5. Complete Tamil story
/// 6. Cultural background
/// 7. Moral or learning
/// 8. Historical references & image attribution
class CulturalStoryDetailScreen extends StatefulWidget {
  final CulturalStory story;
  final bool isBookmarked;
  final VoidCallback onToggleBookmark;

  const CulturalStoryDetailScreen({
    super.key,
    required this.story,
    required this.isBookmarked,
    required this.onToggleBookmark,
  });

  @override
  State<CulturalStoryDetailScreen> createState() =>
      _CulturalStoryDetailScreenState();
}

class _CulturalStoryDetailScreenState extends State<CulturalStoryDetailScreen> {
  late bool _bookmarked;
  _StoryLanguageView _langView = _StoryLanguageView.bilingual;

  @override
  void initState() {
    super.initState();
    _bookmarked = widget.isBookmarked;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final story = widget.story;
    final accent = story.category.accentColor;

    final showEn = _langView != _StoryLanguageView.tamil;
    final showTa = _langView != _StoryLanguageView.english;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 270,
            pinned: true,
            backgroundColor: StorivaTheme.heritageIndigo,
            foregroundColor: Colors.white,
            actions: [
              IconButton(
                tooltip: _bookmarked ? 'Remove bookmark' : 'Save story',
                onPressed: () {
                  setState(() => _bookmarked = !_bookmarked);
                  widget.onToggleBookmark();
                },
                icon: Icon(
                  _bookmarked
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: _bookmarked ? StorivaTheme.antiqueGold : Colors.white,
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  HeritagePhoto(
                    imageUrl: story.coverImageUrl,
                    fit: BoxFit.cover,
                    fallbackColor: accent,
                    fallbackIcon: story.category.icon,
                    attribution:
                        '${story.imageSource} • ${story.photographer} • ${story.imageLicense}',
                    enableFullScreen: true,
                    cacheWidth: 1080,
                  ),
                  IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.25),
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.72),
                          ],
                          stops: const [0.0, 0.45, 1.0],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 14,
                    child: IgnorePointer(
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.9),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              story.subcategory,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.location_on_rounded,
                              size: 14, color: Colors.white),
                          const SizedBox(width: 3),
                          Expanded(
                            child: Text(
                              story.region,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const Icon(Icons.zoom_in_rounded,
                              size: 16, color: Colors.white70),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // English & Tamil Titles
                Text(
                  story.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    fontFamily: 'serif',
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  story.titleTa,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),

                // Meta strip
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Chip(
                      avatar: Icon(story.category.icon, size: 16, color: accent),
                      label: Text(story.category.label),
                    ),
                    Chip(
                      avatar: const Icon(Icons.schedule_rounded, size: 16),
                      label: Text('${story.readMinutes} min read'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Language View Toggle
                SegmentedButton<_StoryLanguageView>(
                  segments: const [
                    ButtonSegment(
                      value: _StoryLanguageView.bilingual,
                      label: Text('Both'),
                    ),
                    ButtonSegment(
                      value: _StoryLanguageView.english,
                      label: Text('English'),
                    ),
                    ButtonSegment(
                      value: _StoryLanguageView.tamil,
                      label: Text('தமிழ்'),
                    ),
                  ],
                  selected: {_langView},
                  onSelectionChanged: (s) =>
                      setState(() => _langView = s.first),
                ),
                const SizedBox(height: 18),

                // Story Description
                if (showEn) ...[
                  Text(
                    story.description,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                ],
                if (showTa) ...[
                  Text(
                    story.descriptionTa,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                ],
                const SizedBox(height: 20),

                // Complete English Story
                if (showEn) ...[
                  _SectionHeader(
                    icon: Icons.menu_book_rounded,
                    title: 'Complete Story (English)',
                    color: accent,
                  ),
                  const SizedBox(height: 10),
                  for (final p in story.storyParagraphs) ...[
                    Text(
                      p,
                      style: theme.textTheme.bodyLarge?.copyWith(height: 1.65),
                    ),
                    const SizedBox(height: 12),
                  ],
                ],

                // Complete Tamil Story
                if (showTa) ...[
                  const SizedBox(height: 8),
                  _SectionHeader(
                    icon: Icons.translate_rounded,
                    title: 'முழுக் கதை (தமிழ்)',
                    color: accent,
                  ),
                  const SizedBox(height: 10),
                  for (final p in story.storyParagraphsTa) ...[
                    Text(
                      p,
                      style: theme.textTheme.bodyLarge?.copyWith(height: 1.65),
                    ),
                    const SizedBox(height: 12),
                  ],
                ],

                // Cultural Background
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: accent.withValues(alpha: 0.25)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _SectionHeader(
                        icon: Icons.public_rounded,
                        title: 'Cultural Background • பண்பாட்டுப் பின்னணி',
                        color: accent,
                      ),
                      const SizedBox(height: 8),
                      if (showEn) ...[
                        Text(
                          story.culturalBackground,
                          style:
                              theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                        ),
                        if (showTa) const SizedBox(height: 8),
                      ],
                      if (showTa)
                        Text(
                          story.culturalBackgroundTa,
                          style:
                              theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                        ),
                    ],
                  ),
                ),

                // Moral or Learning
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: StorivaTheme.antiqueGold.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.lightbulb_outline_rounded,
                        color: StorivaTheme.deepMaroon,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Moral / Learning • நீதி',
                              style: theme.textTheme.labelLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            if (showEn)
                              Text(
                                story.moral,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            if (showTa) ...[
                              const SizedBox(height: 4),
                              Text(
                                story.moralTa,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Historical Reference
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.history_edu_rounded, size: 18),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Historical Reference: ${story.historicalReference}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            height: 1.45,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Gallery images if available
                if (story.galleryImages.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  _SectionHeader(
                    icon: Icons.photo_library_rounded,
                    title: 'Gallery',
                    color: accent,
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 120,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: story.galleryImages.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, index) => HeritagePhoto(
                        imageUrl: story.galleryImages[index],
                        width: 180,
                        height: 120,
                        borderRadius: BorderRadius.circular(14),
                        fallbackColor: accent,
                        attribution: story.imageAttribution,
                      ),
                    ),
                  ),
                ],

                // Image Attribution & Source
                const SizedBox(height: 20),
                Text(
                  'Image Source: ${story.imageSource} • Photographer: ${story.photographer}\nLicense: ${story.imageLicense} • ${story.imageAttribution}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const _SectionHeader({
    required this.icon,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
        ),
      ],
    );
  }
}
