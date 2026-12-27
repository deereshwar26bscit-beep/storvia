import '../models/heritage_item.dart';

/// Maps existing `HeritageItem` entries (from `HeritageSeed`,
/// `IndianCultureSeed`, and `TamilCultureSeed`) to relevant real photographs.
class HeritagePhotosMap {
  HeritagePhotosMap._();

  static const Map<String, String> _byId = {
    // HeritageSeed
    'hampi-stone-chariot': 'https://images.unsplash.com/photo-1600100397608-e4b4f0b17b7b?auto=format&fit=crop&w=700&q=80',
    'kyoto-kintsugi': 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?auto=format&fit=crop&w=700&q=80',
    'intihuatana-solstice': 'https://images.unsplash.com/photo-1526772662000-3f88f10405ff?auto=format&fit=crop&w=700&q=80',
    'west-african-griots': 'https://images.unsplash.com/photo-1516426122078-c23e76319801?auto=format&fit=crop&w=700&q=80',
    'oaxaca-alebrijes': 'https://images.unsplash.com/photo-1513364776144-60967b0f800f?auto=format&fit=crop&w=700&q=80',
    'petra-rose-city': 'https://images.unsplash.com/photo-1509316785289-025f5b846b35?auto=format&fit=crop&w=700&q=80',

    // IndianCultureSeed
    'in-rajasthan-phad': 'https://images.unsplash.com/photo-1599661046289-e31897846e41?auto=format&fit=crop&w=700&q=80',
    'in-kerala-theyyam': 'https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?auto=format&fit=crop&w=700&q=80',
    'in-assam-majuli-masks': 'https://images.unsplash.com/photo-1552728089-57bdde30beb3?auto=format&fit=crop&w=700&q=80',
    'in-tamilnadu-thanjavur': 'https://images.unsplash.com/photo-1582510003544-4d00b7f74220?auto=format&fit=crop&w=700&q=80',
    'in-odisha-pattachitra': 'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?auto=format&fit=crop&w=700&q=80',
    'in-maharashtra-warli': 'https://images.unsplash.com/photo-1548013146-72479768bada?auto=format&fit=crop&w=700&q=80',
    'in-himachal-kullu-dussehra': 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=700&q=80',
    'in-gujarat-rani-ki-vav': 'https://images.unsplash.com/photo-1587474260584-136574528ed5?auto=format&fit=crop&w=700&q=80',

    // TamilCultureSeed
    'ta-pongal': 'https://images.unsplash.com/photo-1574323347407-f5e1ad6d020b?auto=format&fit=crop&w=700&q=80',
    'ta-deepavali': 'https://images.unsplash.com/photo-1605810230434-7631ac76ec81?auto=format&fit=crop&w=700&q=80',
    'ta-onam': 'https://images.unsplash.com/photo-1490750967868-88aa4486c946?auto=format&fit=crop&w=700&q=80',
    'ta-karthigai-deepam': 'https://images.unsplash.com/photo-1509198397868-475647b2a1e5?auto=format&fit=crop&w=700&q=80',
    'ta-puthandu': 'https://images.unsplash.com/photo-1604871000636-074fa5117945?auto=format&fit=crop&w=700&q=80',
    'ta-thaipusam': 'https://images.unsplash.com/photo-1514222134-b57cbb8ce073?auto=format&fit=crop&w=700&q=80',
  };

  static String urlFor(HeritageItem item) {
    final matched = _byId[item.id];
    if (matched != null) return matched;
    return 'https://images.unsplash.com/photo-1524492412937-b28074a5d7da?auto=format&fit=crop&w=700&q=80';
  }
}
