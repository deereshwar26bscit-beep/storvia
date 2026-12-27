import 'package:flutter/material.dart';

/// Data model for an Indian heritage monument / historical place.
class HistoricalPlaceItem {
  final String id;
  final String name;
  final String location;
  final String era;
  final String summary;
  final List<String> highlights;
  final Color accentColor;
  final IconData icon;
  final String imageUrl;

  const HistoricalPlaceItem({
    required this.id,
    required this.name,
    required this.location,
    required this.era,
    required this.summary,
    required this.highlights,
    required this.accentColor,
    required this.icon,
    required this.imageUrl,
  });
}

/// Curated offline seed data for India's heritage monuments.
class HistoricalPlacesSeed {
  static const List<HistoricalPlaceItem> items = [
    HistoricalPlaceItem(
      id: 'place_taj_mahal',
      name: 'Taj Mahal',
      location: 'Agra, Uttar Pradesh',
      era: '1632–1653 CE • Mughal Architecture',
      summary:
          'An ivory-white marble mausoleum on the Yamuna River, celebrated for its symmetry, pietra dura inlay, and serene gardens.',
      highlights: [
        'UNESCO World Heritage Site',
        'Charbagh Persian-style garden layout',
        'Intricate semi-precious stone floral inlay',
      ],
      accentColor: Color(0xFF9E3B24),
      icon: Icons.account_balance_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1564507592333-c60657eea523?auto=format&fit=crop&w=700&q=80',
    ),
    HistoricalPlaceItem(
      id: 'place_brihadeeswarar',
      name: 'Brihadeeswarar Temple',
      location: 'Thanjavur, Tamil Nadu',
      era: '1010 CE • Chola Dynasty',
      summary:
          'Built by Raja Raja Chola I, this granite marvel features a towering 66-meter vimana and monumental stone-carved sculptures.',
      highlights: [
        'Part of the Great Living Chola Temples',
        'Massive monolithic Nandi & granite vimana',
        'Frescoes and Chola-era inscriptions',
      ],
      accentColor: Color(0xFFC8963E),
      icon: Icons.temple_hindu_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1582510003544-4d00b7f74220?auto=format&fit=crop&w=700&q=80',
    ),
    HistoricalPlaceItem(
      id: 'place_hampi',
      name: 'Hampi Monuments',
      location: 'Vijayanagara, Karnataka',
      era: '14th–16th Century • Vijayanagara Empire',
      summary:
          'A boulder-strewn sacred landscape of stone chariots, musical pillars, and royal enclosures along the Tungabhadra River.',
      highlights: [
        'Iconic Stone Chariot at Vittala Temple',
        '56 musical granite pillars',
        'Lotus Mahal and Elephant Stables',
      ],
      accentColor: Color(0xFF2B4570),
      icon: Icons.landscape_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1600100397608-e4b4f0b17b7b?auto=format&fit=crop&w=700&q=80',
    ),
    HistoricalPlaceItem(
      id: 'place_konark',
      name: 'Konark Sun Temple',
      location: 'Konark, Odisha',
      era: '13th Century • Eastern Ganga Dynasty',
      summary:
          'Conceived as a colossal stone chariot of the Sun God Surya, complete with twenty-four intricately carved wheels.',
      highlights: [
        '24 carved stone chariot wheels acting as sundials',
        'Kalinga-style sandstone architecture',
        'UNESCO World Heritage Site',
      ],
      accentColor: Color(0xFF8C4A27),
      icon: Icons.wb_sunny_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?auto=format&fit=crop&w=700&q=80',
    ),
  ];
}
