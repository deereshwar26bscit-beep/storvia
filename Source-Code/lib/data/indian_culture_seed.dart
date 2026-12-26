import '../models/heritage_item.dart';

/// Curated traditional stories from different Indian states.
class IndianCultureSeed {
  IndianCultureSeed._();

  static const List<HeritageItem> stateStories = [
    HeritageItem(
      id: 'in-rajasthan-phad',
      title: 'The Phad Scrolls of Bhilwara',
      subtitle: 'Painted cloth epics sung by wandering Bhopa storytellers',
      region: 'India',
      stateName: 'Rajasthan',
      era: 'Living Heritage',
      yearLabel: '14th Century – Present',
      readMinutes: 4,
      category: HeritageCategory.oralHistories,
      summary:
          'Long hand-painted cotton scrolls unfold beneath oil lamps as Bhopa and Bhopi narrate folk epics of Pabuji and Devnarayan.',
      storyParagraphs: [
        'In Bhilwara, master Joshi painters prepare hand-spun cotton cloth with wheat-flour starch and mineral pigments to depict dozens of intertwined episodes on a single horizontal scroll.',
        'At dusk, a Bhopa plays the ravanhatta fiddle while a Bhopi illuminates each painted scene with a handheld lamp, turning village courtyards into living theaters of memory.',
      ],
      highlights: [
        'Natural earth & mineral pigments',
        'Ravanhatta musical narration',
        'Mobile temple storytelling tradition',
      ],
    ),
    HeritageItem(
      id: 'in-kerala-theyyam',
      title: 'Theyyam: Living Gods of Malabar',
      subtitle: 'Sacred ritual dance-drama in northern Kerala’s groves',
      region: 'India',
      stateName: 'Kerala',
      era: 'Living Heritage',
      yearLabel: 'Ancient – Present',
      readMinutes: 5,
      category: HeritageCategory.traditions,
      summary:
          'In sacred kavu groves, performers adorned in towering headdresses and crimson face paint embody ancestral heroes and protective deities.',
      storyParagraphs: [
        'From Kannur to Kasaragod, Theyyam transforms village shrines through rhythmic chenda drumming, firelight, and intricate organic facial designs called mukhathezhuthu.',
        'Performers spend hours in meditative preparation before stepping into the courtyard to bless families and recount local legends.',
      ],
      highlights: [
        'Over 400 documented Theyyam forms',
        'Chenda & ilathalam percussion',
        'Sacred grove (kavu) community gatherings',
      ],
    ),
    HeritageItem(
      id: 'in-assam-majuli-masks',
      title: 'Majuli’s Bamboo Mukha Masks',
      subtitle: 'Theatrical mask-making on the Brahmaputra river island',
      region: 'India',
      stateName: 'Assam',
      era: 'Classical',
      yearLabel: '16th Century – Present',
      readMinutes: 4,
      category: HeritageCategory.crafts,
      summary:
          'Artisans of Samaguri Satra weave split bamboo and river clay into expressive mythological masks for Sattriya Bhaona performances.',
      storyParagraphs: [
        'Introduced by saint-scholar Srimanta Sankardev, Bhaona plays bring epics to life with oversized, lightweight masks crafted from local jati bamboo and alluvial clay.',
        'Layers of cotton cloth, cow dung, and natural dyes give each mask durability and luminous expression under stage lamps.',
      ],
      highlights: [
        'Samaguri Satra monastic craft',
        'Eco-friendly bamboo & river clay',
        'Paired with Sattriya dance-drama',
      ],
    ),
    HeritageItem(
      id: 'in-tamilnadu-thanjavur',
      title: 'Brihadeeswarar’s Chola Granite',
      subtitle: 'Monumental 11th-century temple engineering in Thanjavur',
      region: 'India',
      stateName: 'Tamil Nadu',
      era: 'Medieval',
      yearLabel: '1010 CE',
      readMinutes: 5,
      category: HeritageCategory.monuments,
      summary:
          'Built by Raja Raja Chola I without mortar, the 66-meter granite vimana crowns Thanjavur with a monolithic 80-ton capstone.',
      storyParagraphs: [
        'Completed in 1010 CE, the Brihadeeswarar Temple showcases Chola mastery of interlocking granite masonry, Bharatanatyam karanas carved in relief, and bronze casting.',
        'Walls inscribed in Tamil preserve meticulous records of musicians, weavers, and lamp-keepers who sustained the temple.',
      ],
      highlights: [
        'Great Living Chola Temples (UNESCO)',
        'Interlocking mortarless granite',
        '108 Bharatanatyam dance reliefs',
      ],
    ),
    HeritageItem(
      id: 'in-odisha-pattachitra',
      title: 'Pattachitra of Raghurajpur',
      subtitle: 'Conch-shell white & stone-pigment scroll painting',
      region: 'India',
      stateName: 'Odisha',
      era: 'Classical',
      yearLabel: '12th Century – Present',
      readMinutes: 4,
      category: HeritageCategory.crafts,
      summary:
          'In the heritage craft village of Raghurajpur, Chitrakars paint intricate mythological borders on tamarind-seed-primed cloth.',
      storyParagraphs: [
        'Every Pattachitra canvas begins with layers of old cotton cloth bonded with tamarind-seed paste and burnished with smooth river pebbles.',
        'Brushes made from squirrel or mouse hair trace fine floral borders around stories of Jagannath, Krishna, and coastal folklore.',
      ],
      highlights: [
        'Raghurajpur Heritage Crafts Village',
        'Conch-shell white (shankha) pigment',
        'Palm-leaf (talapatra) etching tradition',
      ],
    ),
    HeritageItem(
      id: 'in-maharashtra-warli',
      title: 'Warli Geometry of the Sahyadri',
      subtitle: 'Rice-paste wall murals celebrating harvest and nature',
      region: 'India',
      stateName: 'Maharashtra',
      era: 'Living Heritage',
      yearLabel: 'Ancient – Present',
      readMinutes: 3,
      category: HeritageCategory.traditions,
      summary:
          'Using only circles, triangles, and squares in white rice paste on red ochre walls, Warli artists portray the rhythm of forest life.',
      storyParagraphs: [
        'In the Palghar hills, Warli women traditionally painted mud-plastered walls with ground rice paste during weddings and harvests.',
        'The spiral Tarpa dance at the center of many murals symbolizes unity between people, forests, and seasons.',
      ],
      highlights: [
        'Three sacred shapes: circle, triangle, square',
        'White rice paste on geru (red ochre)',
        'Depictions of the Tarpa circle dance',
      ],
    ),
    HeritageItem(
      id: 'in-himachal-kullu-dussehra',
      title: 'Kullu Dussehra & Devta Gatherings',
      subtitle: 'Mountain valley convergence of village deities in Himachal',
      region: 'India',
      stateName: 'Himachal Pradesh',
      era: 'Living Heritage',
      yearLabel: '17th Century – Present',
      readMinutes: 4,
      category: HeritageCategory.festivals,
      summary:
          'Each autumn, hundreds of silver-adorned palanquins descend from Himalayan hamlets to Dhalpur Maidan amid brass horns and folk dance.',
      storyParagraphs: [
        'Unlike celebrations elsewhere, Kullu Dussehra begins on Vijayadashami and unfolds for seven days of music, Nati circle dances, and community feasts.',
        'Carved wooden raths and resounding narsingha trumpets link remote mountain valleys in shared heritage.',
      ],
      highlights: [
        'Over 200 village devta palanquins',
        'Traditional Nati folk dance',
        'Narsingha & dhol-nagada ensembles',
      ],
    ),
    HeritageItem(
      id: 'in-gujarat-rani-ki-vav',
      title: 'Rani ki Vav: Inverted Water Temple',
      subtitle: 'Seven-story sculpted stepwell in Patan, Gujarat',
      region: 'India',
      stateName: 'Gujarat',
      era: 'Medieval',
      yearLabel: '11th Century CE',
      readMinutes: 4,
      category: HeritageCategory.monuments,
      summary:
          'Commissioned by Queen Udayamati, Rani ki Vav descends seven sculpted sandstone pavilions into cool subterranean aquifers.',
      storyParagraphs: [
        'Designed as an inverted temple honoring the sanctity of water, the stepwell shelters over 500 major sculptures and geometric friezes.',
        'For centuries, travelers and townsfolk descended its shaded steps to escape the summer heat and gather water.',
      ],
      highlights: [
        'UNESCO World Heritage Stepwell',
        '7 levels of Maru-Gurjara sandstone art',
        'Featured on India’s 100-rupee note',
      ],
    ),
  ];

  static List<String> get states {
    final seen = <String>[];
    for (final item in stateStories) {
      final s = item.stateName;
      if (s != null && !seen.contains(s)) {
        seen.add(s);
      }
    }
    return seen;
  }
}
