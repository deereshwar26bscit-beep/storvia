import '../models/cultural_story.dart';
import 'indian_traditional_stories_seed.dart';
import 'tamil_cultural_stories_seed.dart';
import 'indian_state_stories_seed.dart';
import 'world_folklore_stories_seed.dart';

/// Aggregates all 100+ new bilingual cultural stories across four categories,
/// without modifying or overwriting the original 30 stories in
/// `TraditionalStoriesSeed`.
class CulturalStoryLibrary {
  CulturalStoryLibrary._();

  static final List<CulturalStory> allStories = List.unmodifiable([
    ...IndianTraditionalStoriesSeed.items,
    ...TamilCulturalStoriesSeed.items,
    ...IndianStateStoriesSeed.items,
    ...WorldFolkloreStoriesSeed.items,
  ]);

  static List<CulturalStory> filter({
    CulturalStoryCategory? category,
    String query = '',
    Set<String>? onlyIds,
  }) {
    final q = query.trim().toLowerCase();
    return allStories.where((story) {
      if (category != null && story.category != category) return false;
      if (onlyIds != null && !onlyIds.contains(story.id)) return false;
      if (q.isEmpty) return true;
      return story.title.toLowerCase().contains(q) ||
          story.titleTa.toLowerCase().contains(q) ||
          story.region.toLowerCase().contains(q) ||
          story.subcategory.toLowerCase().contains(q) ||
          story.description.toLowerCase().contains(q) ||
          story.descriptionTa.toLowerCase().contains(q) ||
          story.tags.any((t) => t.toLowerCase().contains(q));
    }).toList();
  }

  static int countForCategory(CulturalStoryCategory category) {
    return allStories.where((s) => s.category == category).length;
  }
}
