import 'package:flutter/material.dart';

/// Categories of cultural and heritage stories in Storiva.
enum HeritageCategory {
  monuments(
    label: 'Monuments',
    subtitle: 'Temples, forts & ancient stone',
    icon: Icons.account_balance_outlined,
    accentHex: 0xFF9E3B24,
  ),
  traditions(
    label: 'Living Traditions',
    subtitle: 'Rituals, music & dance',
    icon: Icons.auto_awesome_outlined,
    accentHex: 0xFFC8963E,
  ),
  festivals(
    label: 'Festivals',
    subtitle: 'Seasonal gatherings & light',
    icon: Icons.celebration_outlined,
    accentHex: 0xFF2B4570,
  ),
  crafts(
    label: 'Artisanal Crafts',
    subtitle: 'Weaves, pottery & metalwork',
    icon: Icons.palette_outlined,
    accentHex: 0xFF5A6B47,
  ),
  oralHistories(
    label: 'Oral Histories',
    subtitle: 'Folklore, epics & voices',
    icon: Icons.menu_book_outlined,
    accentHex: 0xFF6B3A5B,
  );

  final String label;
  final String subtitle;
  final IconData icon;
  final int accentHex;

  const HeritageCategory({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.accentHex,
  });

  Color get accentColor => Color(accentHex);
}

/// Offline-first model representing a cultural story or heritage site.
class HeritageItem {
  final String id;
  final String title;
  final String subtitle;
  final String region;
  final String? stateName;
  final String era;
  final String yearLabel;
  final int readMinutes;
  final HeritageCategory category;
  final String summary;
  final List<String> storyParagraphs;
  final List<String> highlights;

  const HeritageItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.region,
    this.stateName,
    required this.era,
    required this.yearLabel,
    required this.readMinutes,
    required this.category,
    required this.summary,
    required this.storyParagraphs,
    required this.highlights,
  });
}
