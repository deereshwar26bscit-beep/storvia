import 'package:flutter/material.dart';

/// Data model for a traditional art form, dance, or handicraft.
class TraditionalArtItem {
  final String id;
  final String name;
  final String categoryLabel;
  final String origin;
  final String summary;
  final List<String> details;
  final Color accentColor;
  final IconData icon;
  final String imageUrl;

  const TraditionalArtItem({
    required this.id,
    required this.name,
    required this.categoryLabel,
    required this.origin,
    required this.summary,
    required this.details,
    required this.accentColor,
    required this.icon,
    required this.imageUrl,
  });
}

/// Curated offline seed data for traditional arts, dances, and handicrafts.
class TraditionalArtsSeed {
  static const List<TraditionalArtItem> items = [
    TraditionalArtItem(
      id: 'art_bharatanatyam',
      name: 'Bharatanatyam',
      categoryLabel: 'Classical Dance',
      origin: 'Tamil Nadu',
      summary:
          'One of India’s oldest classical dance forms, uniting expressive abhinaya (storytelling), rhythmic footwork, and sculptural mudras.',
      details: [
        'Rooted in the Natya Shastra and temple traditions of Tamil Nadu',
        'Combines Bhava (expression), Raga (melody), and Tala (rhythm)',
        'Accompanied by Carnatic music, nattuvangam, mridangam, and violin',
      ],
      accentColor: Color(0xFF9E3B24),
      icon: Icons.accessibility_new_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?auto=format&fit=crop&w=700&q=80',
    ),
    TraditionalArtItem(
      id: 'art_folk_dances',
      name: 'Folk Dances',
      categoryLabel: 'Regional Traditions',
      origin: 'Pan-India (Garba, Bhangra, Karakattam)',
      summary:
          'Vibrant community dances celebrating harvests, seasons, and devotion—from Gujarat’s Garba circles to Punjab’s Bhangra and Tamil Karakattam.',
      details: [
        'Garba & Dandiya Raas: Circular devotional dances during Navratri',
        'Bhangra: High-energy harvest dance accompanied by the dhol drum',
        'Karakattam: Balancing decorated pots while dancing to folk rhythms',
      ],
      accentColor: Color(0xFFC8963E),
      icon: Icons.celebration_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1514222134-b57cbb8ce073?auto=format&fit=crop&w=700&q=80',
    ),
    TraditionalArtItem(
      id: 'art_handicrafts',
      name: 'Heritage Handicrafts',
      categoryLabel: 'Artisan Crafts',
      origin: 'Thanjavur, Jaipur & Kutch',
      summary:
          'Centuries-old artisan traditions including gold-leaf Tanjore paintings, hand-carved wooden toys, pottery, and mirror-work embroidery.',
      details: [
        'Tanjore Painting: Richly gilded panels with semi-precious stones',
        'Terracotta & Blue Pottery: Hand-thrown clay and glazed ceramics',
        'Channapatna & Kondapalli: Eco-friendly lacquered wooden toys',
      ],
      accentColor: Color(0xFF2B4570),
      icon: Icons.palette_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1513364776144-60967b0f800f?auto=format&fit=crop&w=700&q=80',
    ),
    TraditionalArtItem(
      id: 'art_handloom',
      name: 'Kanchipuram & Handloom',
      categoryLabel: 'Textile Heritage',
      origin: 'Kanchipuram & Varanasi',
      summary:
          'Handwoven silk and cotton textiles featuring temple borders, zari brocade, and motifs inspired by nature and architecture.',
      details: [
        'Korvai weaving interlocks contrasting borders with the body',
        'Pure mulberry silk and silver-gilt zari threads',
        'GI-tagged heritage craft passed down through weaver families',
      ],
      accentColor: Color(0xFF6B3E6E),
      icon: Icons.texture_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=700&q=80',
    ),
  ];
}
