import 'package:flutter/material.dart';

/// Data model for a traditional Indian food or culinary heritage item.
class TraditionalFoodItem {
  final String id;
  final String name;
  final String region;
  final String occasion;
  final String summary;
  final List<String> highlights;
  final Color accentColor;
  final IconData icon;
  final String imageUrl;

  const TraditionalFoodItem({
    required this.id,
    required this.name,
    required this.region,
    required this.occasion,
    required this.summary,
    required this.highlights,
    required this.accentColor,
    required this.icon,
    required this.imageUrl,
  });
}

/// Curated offline seed data for traditional Indian foods and culinary customs.
class TraditionalFoodSeed {
  static const List<TraditionalFoodItem> items = [
    TraditionalFoodItem(
      id: 'food_sadya',
      name: 'Banana Leaf Feast (Sadya)',
      region: 'Kerala & Tamil Nadu',
      occasion: 'Onam, Pongal & Weddings',
      summary:
          'A ceremonial vegetarian feast served on a fresh plantain leaf, balancing sweet, sour, spicy, and astringent flavors in a set order.',
      highlights: [
        'Served on a fresh green banana leaf for aroma and warmth',
        'Includes sambar, avial, rasam, thoran, papadam, and payasam',
        'Eaten by hand as a communal celebration of abundance',
      ],
      accentColor: Color(0xFF3E6B48),
      icon: Icons.eco_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=700&q=80',
    ),
    TraditionalFoodItem(
      id: 'food_tiffin',
      name: 'Idli, Dosa & Filter Coffee',
      region: 'South India',
      occasion: 'Daily Heritage & Morning Rituals',
      summary:
          'Fermented rice-and-lentil staples paired with coconut chutney, sambar, and aromatic brass-filtered degree coffee.',
      highlights: [
        'Natural overnight fermentation for light, nutritious meals',
        'Crispy dosa, steamed idli, and spiced pongal',
        'Davara-tumbler filter coffee brewed with chicory',
      ],
      accentColor: Color(0xFFC8963E),
      icon: Icons.coffee_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=700&q=80',
    ),
    TraditionalFoodItem(
      id: 'food_biryani',
      name: 'Dum Biryani & Royal Cuisine',
      region: 'Hyderabad, Lucknow & Arcot',
      occasion: 'Festivals & Celebrations',
      summary:
          'Fragrant basmati or seeraga samba rice slow-cooked in a sealed pot (dum) with saffron, whole spices, and caramelized onions.',
      highlights: [
        'Slow-steamed in sealed clay or copper handis',
        'Layered with saffron, mint, cardamom, and star anise',
        'Distinct regional styles from Hyderabadi to Ambur',
      ],
      accentColor: Color(0xFF9E3B24),
      icon: Icons.rice_bowl_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?auto=format&fit=crop&w=700&q=80',
    ),
    TraditionalFoodItem(
      id: 'food_thali',
      name: 'Regional Thali & Sweets',
      region: 'Pan-India (Gujarat, Rajasthan, Bengal)',
      occasion: 'Festive & Seasonal Dining',
      summary:
          'A balanced platter uniting grains, lentils, pickles, flatbreads, and traditional sweets like laddu, mysore pak, and payasam.',
      highlights: [
        'Celebrates seasonal harvests and local spices',
        'Includes flatbreads like roti, bhakri, and appam',
        'Festive mithai crafted with jaggery, ghee, and cardamom',
      ],
      accentColor: Color(0xFF2B4570),
      icon: Icons.restaurant_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1547592166-23ac45744acd?auto=format&fit=crop&w=700&q=80',
    ),
  ];
}
