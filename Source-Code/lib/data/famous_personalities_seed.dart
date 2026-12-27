import 'package:flutter/material.dart';

/// Data model for a cultural or historical personality.
class FamousPersonalityItem {
  final String id;
  final String name;
  final String role;
  final String era;
  final String summary;
  final List<String> contributions;
  final Color accentColor;
  final IconData icon;
  final String imageUrl;

  const FamousPersonalityItem({
    required this.id,
    required this.name,
    required this.role,
    required this.era,
    required this.summary,
    required this.contributions,
    required this.accentColor,
    required this.icon,
    required this.imageUrl,
  });
}

/// Curated offline seed data for cultural and historical figures.
class FamousPersonalitiesSeed {
  static const List<FamousPersonalityItem> items = [
    FamousPersonalityItem(
      id: 'person_thiruvalluvar',
      name: 'Thiruvalluvar',
      role: 'Poet & Philosopher',
      era: 'Classical Sangam Era',
      summary:
          'Author of the Thirukkural, a timeless Tamil classic of 1,330 couplets on ethics, governance, and love.',
      contributions: [
        'Composed the Thirukkural across 133 chapters',
        'Shaped Tamil ethical and literary thought for two millennia',
        'Translated into dozens of world languages',
      ],
      accentColor: Color(0xFF9E3B24),
      icon: Icons.menu_book_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1455390582262-044cdead277a?auto=format&fit=crop&w=700&q=80',
    ),
    FamousPersonalityItem(
      id: 'person_raja_raja_chola',
      name: 'Raja Raja Chola I',
      role: 'Chola Emperor & Patron',
      era: '985–1014 CE • Chola Dynasty',
      summary:
          'Visionary ruler who commissioned the Brihadeeswarar Temple and elevated Tamil architecture, bronze art, and maritime trade.',
      contributions: [
        'Built the UNESCO-listed Brihadeeswarar Temple in Thanjavur',
        'Expanded Chola maritime networks across Southeast Asia',
        'Patronized temple music, dance, and bronze sculpture',
      ],
      accentColor: Color(0xFFC8963E),
      icon: Icons.castle_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1582510003544-4d00b7f74220?auto=format&fit=crop&w=700&q=80',
    ),
    FamousPersonalityItem(
      id: 'person_tagore',
      name: 'Rabindranath Tagore',
      role: 'Polymath, Poet & Composer',
      era: '1861–1941 • Bengal Renaissance',
      summary:
          'First non-European Nobel laureate in Literature, whose poetry, songs, and Santiniketan school reshaped modern Indian culture.',
      contributions: [
        'Awarded the 1913 Nobel Prize in Literature for Gitanjali',
        'Founded Visva-Bharati University at Santiniketan',
        'Composed Rabindra Sangeet and India’s national anthem',
      ],
      accentColor: Color(0xFF2B4570),
      icon: Icons.music_note_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1513836279014-a89f7a76ae86?auto=format&fit=crop&w=700&q=80',
    ),
    FamousPersonalityItem(
      id: 'person_rukmini_devi',
      name: 'Rukmini Devi Arundale',
      role: 'Classical Dancer & Revivalist',
      era: '1904–1986 • Modern Cultural Revival',
      summary:
          'Pioneering artist who revived Bharatanatyam on the concert stage and founded Kalakshetra in Chennai.',
      contributions: [
        'Revived and dignified Bharatanatyam as a classical art form',
        'Founded Kalakshetra Foundation for dance, music, and crafts',
        'Integrated traditional handloom and costume aesthetics',
      ],
      accentColor: Color(0xFF6B3E6E),
      icon: Icons.theater_comedy_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?auto=format&fit=crop&w=700&q=80',
    ),
  ];
}
