import 'package:flutter/material.dart';

/// Data model for a traditional folk tale or legend.
class TraditionalStoryItem {
  final String id;
  final String title;
  final String origin;
  final String eraOrTradition;
  final String summary;
  final List<String> storyParagraphs;
  final String moral;
  final Color accentColor;
  final IconData icon;

  const TraditionalStoryItem({
    required this.id,
    required this.title,
    required this.origin,
    required this.eraOrTradition,
    required this.summary,
    required this.storyParagraphs,
    required this.moral,
    required this.accentColor,
    required this.icon,
  });
}

/// Curated offline seed data for traditional folk tales and legends.
class TraditionalStoriesSeed {
  static const List<TraditionalStoryItem> items = [
    TraditionalStoryItem(
      id: 'story_tenali_pot',
      title: 'Tenali Raman & the Pot of Wisdom',
      origin: 'Vijayanagara Court',
      eraOrTradition: '16th Century • Telugu & South Indian Folklore',
      summary:
          'How the witty court poet outsmarted a rival scholar using nothing more than a clay pot and sharp observation.',
      storyParagraphs: [
        'When Emperor Krishnadevaraya challenged his court to bring him a "pot full of wisdom," scholars pored over ancient palm-leaf manuscripts in vain.',
        'Tenali Raman planted a small pumpkin vine inside a narrow-necked clay pot and tended it until the pumpkin grew too large to pass back through the opening.',
        'Presenting the pot to the Emperor, Raman explained that wisdom, like the pumpkin, grows quietly within a humble vessel—and only careful thought reveals how it came to be.',
      ],
      moral: 'True wit sees the simple truth hidden behind complex riddles.',
      accentColor: Color(0xFF9E3B24),
      icon: Icons.auto_stories_rounded,
    ),
    TraditionalStoryItem(
      id: 'story_vikram_betal',
      title: 'Vikramaditya & the Betal',
      origin: 'Ujjain',
      eraOrTradition: 'Classical Sanskrit • Baital Pachisi',
      summary:
          'The legendary king’s midnight quest, where every riddle posed by the spirit tests justice, duty, and silence.',
      storyParagraphs: [
        'Tasked with carrying a clever spirit named Betal from an ancient tree in silence, King Vikramaditya listened as Betal told twenty-five gripping tales.',
        'At the end of each story, Betal posed a moral dilemma: if the king knew the answer and stayed silent, his head would shatter; if he spoke, Betal would fly back to the tree.',
        'Choosing righteousness over convenience every single time, Vikramaditya proved that a ruler’s integrity is worth more than an easy victory.',
      ],
      moral: 'Integrity means speaking the truth even when silence is easier.',
      accentColor: Color(0xFF2B4570),
      icon: Icons.nights_stay_rounded,
    ),
    TraditionalStoryItem(
      id: 'story_kannagi',
      title: 'Kannagi’s Anklet',
      origin: 'Puhar & Madurai',
      eraOrTradition: 'Sangam Era • Silappathikaram',
      summary:
          'The enduring Tamil legend of Kannagi, whose golden anklet stood as proof of truth and unwavering courage.',
      storyParagraphs: [
        'After her husband Kovalan was wrongly accused of stealing the queen’s anklet in Madurai, Kannagi marched into the royal court with her own remaining anklet.',
        'Breaking it open before the king, she revealed rubies inside—proving her husband’s innocence, as the queen’s anklet was filled with pearls.',
        'Remembered across centuries, Kannagi’s story celebrates moral courage and the power of truth to challenge even a throne.',
      ],
      moral: 'Truth and courage endure long after empires fade.',
      accentColor: Color(0xFFC8963E),
      icon: Icons.temple_hindu_rounded,
    ),
    TraditionalStoryItem(
      id: 'story_panchatantra_monkey',
      title: 'The Monkey & the Crocodile',
      origin: 'Ancient India',
      eraOrTradition: 'Panchatantra • Oral Fable Tradition',
      summary:
          'A timeless fable about friendship, quick thinking, and staying calm when danger strikes.',
      storyParagraphs: [
        'A clever monkey shared sweet jamun fruits from his riverbank tree with a friendly crocodile every day.',
        'When the crocodile’s wife demanded the monkey’s heart, the crocodile carried his friend mid-river before confessing the plot.',
        'Without panicking, the monkey claimed he had left his heart safely on the tree—convincing the crocodile to swim back so he could leap to safety.',
      ],
      moral: 'Presence of mind is the strongest shield in a crisis.',
      accentColor: Color(0xFF3E6B48),
      icon: Icons.forest_rounded,
    ),
  ];
}
