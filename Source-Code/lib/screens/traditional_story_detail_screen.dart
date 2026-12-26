import 'package:flutter/material.dart';
import '../data/traditional_stories_seed.dart';

/// Full-screen detail page for a traditional story with English & Tamil
/// toggle, photo header with offline fallback, cultural background, and favourite button.
class TraditionalStoryDetailScreen extends StatefulWidget {
  final TraditionalStoryItem story;
  final bool isFavourite;
  final VoidCallback onToggleFavourite;
  final bool initialTamil;

  const TraditionalStoryDetailScreen({
    super.key,
    required this.story,
    required this.isFavourite,
    required this.onToggleFavourite,
    this.initialTamil = false,
  });

  @override
  State<TraditionalStoryDetailScreen> createState() =>
      _TraditionalStoryDetailScreenState();
}

class _TraditionalStoryDetailScreenState
    extends State<TraditionalStoryDetailScreen> {
  late bool _isTamil;
  late bool _isFavourite;

  @override
  void initState() {
    super.initState();
    _isTamil = widget.initialTamil;
    _isFavourite = widget.isFavourite;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final story = widget.story;
    final title = _isTamil ? story.titleTa : story.title;
    final background =
        _isTamil ? story.culturalBackgroundTa : story.culturalBackground;
    final paragraphs =
        _isTamil ? story.storyParagraphsTa : story.storyParagraphs;
    final moral = _isTamil ? story.moralTa : story.moral;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 230,
            pinned: true,
            actions: [
              TextButton.icon(
                onPressed: () => setState(() => _isTamil = !_isTamil),
                icon: const Icon(Icons.translate_rounded, color: Colors.white),
                label: Text(
                  _isTamil ? 'EN' : 'தமிழ்',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  setState(() => _isFavourite = !_isFavourite);
                  widget.onToggleFavourite();
                },
                icon: Icon(
                  _isFavourite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: _isFavourite ? Colors.redAccent : Colors.white,
                ),
                tooltip: _isFavourite ? 'Remove favourite' : 'Add to favourites',
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    story.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: story.accentColor.withValues(alpha: 0.85),
                      child: Center(
                        child: Icon(story.icon, size: 64, color: Colors.white70),
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.25),
                          Colors.black.withValues(alpha: 0.72),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 36),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Row(
                  children: [
                    Icon(story.icon, color: story.accentColor, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${story.origin} • ${story.eraOrTradition}',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: story.accentColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: story.accentColor.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: story.accentColor.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _isTamil ? 'பண்பாட்டுப் பின்னணி' : 'Cultural Background',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: story.accentColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        background,
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                for (final p in paragraphs) ...[
                  Text(
                    p,
                    style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
                  ),
                  const SizedBox(height: 14),
                ],
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: story.accentColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.lightbulb_outline,
                          color: story.accentColor, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          '${_isTamil ? 'நீதி' : 'Moral'}: $moral',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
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
