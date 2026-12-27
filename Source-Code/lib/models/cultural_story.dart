import 'package:flutter/material.dart';

/// Top-level categories for the expanded Storiva cultural story library.
enum CulturalStoryCategory {
  indianTraditional(
    'Indian Traditional',
    'இந்திய மரபுக் கதைகள்',
    Icons.auto_stories_rounded,
    Color(0xFF9E3B24),
  ),
  tamilCultural(
    'Tamil Cultural',
    'தமிழ் பண்பாட்டுக் கதைகள்',
    Icons.temple_hindu_rounded,
    Color(0xFFC8963E),
  ),
  indianStates(
    'Indian States & UTs',
    'இந்திய மாநிலங்கள் & யூ.பி.',
    Icons.map_rounded,
    Color(0xFF243B55),
  ),
  worldFolklore(
    'World Folklore',
    'உலக நாட்டுப்புறக் கதைகள்',
    Icons.public_rounded,
    Color(0xFF3E6B48),
  );

  final String label;
  final String labelTa;
  final IconData icon;
  final Color accentColor;

  const CulturalStoryCategory(
    this.label,
    this.labelTa,
    this.icon,
    this.accentColor,
  );
}

/// Complete data model for a bilingual cultural story with real photograph
/// metadata, licensing, attribution, and historical context.
class CulturalStory {
  final String id;
  final String title;
  final String titleTa;
  final CulturalStoryCategory category;
  final String subcategory;
  final String region;
  final int readMinutes;
  final String description;
  final String descriptionTa;
  final List<String> storyParagraphs;
  final List<String> storyParagraphsTa;
  final String culturalBackground;
  final String culturalBackgroundTa;
  final String moral;
  final String moralTa;
  final String historicalReference;
  final List<String> tags;

  // Image & attribution fields
  final String coverImageUrl;
  final String thumbnailImageUrl;
  final List<String> galleryImages;
  final String imageSource;
  final String photographer;
  final String imageLicense;
  final String imageAttribution;
  final String sourceUrl;

  const CulturalStory({
    required this.id,
    required this.title,
    required this.titleTa,
    required this.category,
    required this.subcategory,
    required this.region,
    required this.readMinutes,
    required this.description,
    required this.descriptionTa,
    required this.storyParagraphs,
    required this.storyParagraphsTa,
    required this.culturalBackground,
    required this.culturalBackgroundTa,
    required this.moral,
    required this.moralTa,
    required this.historicalReference,
    required this.tags,
    required this.coverImageUrl,
    required this.thumbnailImageUrl,
    this.galleryImages = const [],
    required this.imageSource,
    required this.photographer,
    required this.imageLicense,
    required this.imageAttribution,
    required this.sourceUrl,
  });
}
