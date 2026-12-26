import '../models/heritage_item.dart';

/// Offline curated cultural & heritage stories for Storiva.
class HeritageSeed {
  HeritageSeed._();

  static const List<HeritageItem> items = [
    HeritageItem(
      id: 'hampi-stone-chariot',
      title: 'The Stone Chariot of Hampi',
      subtitle: 'Vijayanagara granite artistry along the Tungabhadra',
      region: 'South Asia',
      era: 'Medieval',
      yearLabel: '16th Century CE',
      readMinutes: 4,
      category: HeritageCategory.monuments,
      summary:
          'Carved from monolithic granite blocks inside the Vittala Temple complex, the Stone Chariot stands as a timeless tribute to Vijayanagara craftsmanship.',
      storyParagraphs: [
        'At the heart of Hampi’s Vittala Temple courtyard rests a shrine shaped like a ceremonial temple chariot. Though it appears carved from a single stone, master sculptors fitted interlocking granite blocks with seamless precision.',
        'Its stone wheels once rotated freely, and delicate friezes along the base depict processions, musicians, and mythical guardians.',
      ],
      highlights: [
        'UNESCO World Heritage Site',
        'Interlocking granite joinery',
        'Musical pillars in the adjacent mandapa',
      ],
    ),
    HeritageItem(
      id: 'kyoto-kintsugi',
      title: 'Kintsugi: Beauty in Repair',
      subtitle: 'Mending fractured ceramics with urushi lacquer and gold',
      region: 'East Asia',
      era: 'Classical',
      yearLabel: '15th Century CE',
      readMinutes: 3,
      category: HeritageCategory.crafts,
      summary:
          'Rather than hiding cracks, Kintsugi illuminates every fracture with dusted gold, honoring an object’s lived history and resilience.',
      storyParagraphs: [
        'Originating in Japan’s tea-ceremony culture, Kintsugi treats breakage not as an ending, but as a chapter worth preserving.',
        'Artisans bond shards with tree-sap urushi lacquer and finish each seam with gold powder, turning repaired bowls into cherished heirlooms.',
      ],
      highlights: [
        'Wabi-sabi philosophy',
        'Natural urushi tree lacquer',
        'Tea ceremony heirloom craft',
      ],
    ),
    HeritageItem(
      id: 'intihuatana-solstice',
      title: 'Intihuatana & Solstice Gatherings',
      subtitle: 'Andean astronomy and seasonal renewal ceremonies',
      region: 'South America',
      era: 'Ancient',
      yearLabel: 'c. 1450 CE',
      readMinutes: 5,
      category: HeritageCategory.festivals,
      summary:
          'High in the Andes, carved stone pillars marked the sun’s seasonal turning points, anchoring communal harvest and solstice festivals.',
      storyParagraphs: [
        'For Andean communities, the sun’s path across mountain peaks governed planting, harvest, and civic renewal.',
        'During winter solstice celebrations, music, woven textiles, and offerings gathered families in gratitude for the returning light.',
      ],
      highlights: [
        'Solstice shadow alignment',
        'Andean communal reciprocity (Ayni)',
        'Living solstice traditions',
      ],
    ),
    HeritageItem(
      id: 'west-african-griots',
      title: 'Voices of the Griots',
      subtitle: 'Living libraries of West African genealogy and song',
      region: 'West Africa',
      era: 'Living Heritage',
      yearLabel: '13th Century – Present',
      readMinutes: 4,
      category: HeritageCategory.oralHistories,
      summary:
          'Accompanied by the 21-string kora, griots preserve centuries of lineage, proverbs, and civic memory through spoken poetry and music.',
      storyParagraphs: [
        'Before written archives, griots served as historians, mediators, and poets across the Mali Empire and beyond.',
        'Their performances weave historical epics with contemporary counsel, reminding communities where they come from.',
      ],
      highlights: [
        '21-string kora accompaniment',
        'Epic of Sundiata Keita',
        'Intergenerational oral transmission',
      ],
    ),
    HeritageItem(
      id: 'oaxaca-alebrijes',
      title: 'Copal Wood & Dream Guardians',
      subtitle: 'Hand-carved Zapotec folkloric sculptures of Oaxaca',
      region: 'Mesoamerica',
      era: 'Living Heritage',
      yearLabel: '20th Century – Present',
      readMinutes: 3,
      category: HeritageCategory.traditions,
      summary:
          'In Oaxaca’s valleys, families carve aromatic copal branches into vibrant mythical figures painted with intricate Zapotec motifs.',
      storyParagraphs: [
        'Each sculpture begins with sun-dried copal wood, shaped by hand over weeks before receiving layers of fine brushwork.',
        'Dots, waves, and diamond patterns echo ancient textile and stone symbols passed down through generations.',
      ],
      highlights: [
        'Sustainably harvested copal wood',
        'Natural cochineal & indigo pigments',
        'Family-run artisan workshops',
      ],
    ),
    HeritageItem(
      id: 'petra-rose-city',
      title: 'Petra’s Carved Rose Canyons',
      subtitle: 'Nabataean water engineering in desert sandstone',
      region: 'Middle East',
      era: 'Ancient',
      yearLabel: 'c. 300 BCE',
      readMinutes: 5,
      category: HeritageCategory.monuments,
      summary:
          'Beyond the narrow Siq canyon, the Nabataeans sculpted monumental facades and engineered concealed cisterns that sustained a desert metropolis.',
      storyParagraphs: [
        'Petra flourished at the crossroads of frankincense and spice routes not only for its dramatic rose-red facades, but for its mastery of flash-flood hydrology.',
        'Terracotta conduits, dams, and rock-cut reservoirs turned arid cliffs into a thriving oasis.',
      ],
      highlights: [
        'Al-Khazneh sandstone facade',
        'Nabataean hydraulic conduits',
        'Caravan trade crossroads',
      ],
    ),
  ];
}
