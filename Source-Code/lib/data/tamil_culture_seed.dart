import '../models/heritage_item.dart';

/// Curated stories explaining Tamil culture and major celebrations including
/// Pongal, Deepavali (Diwali), Onam, Karthigai Deepam, Puthandu, and Thaipusam.
class TamilCultureSeed {
  TamilCultureSeed._();

  static const List<HeritageItem> celebrations = [
    HeritageItem(
      id: 'ta-pongal',
      title: 'Pongal: The Harvest Thanksgiving',
      subtitle: 'Four days of gratitude to the Sun, Earth, and cattle',
      region: 'Tamil Culture',
      stateName: 'Tamil Nadu',
      era: 'Living Heritage',
      yearLabel: 'Thai (Mid-January)',
      readMinutes: 4,
      category: HeritageCategory.festivals,
      summary:
          'Families boil newly harvested rice with jaggery and milk in clay pots at dawn, cheering "Pongalo Pongal!" as it brims over in abundance.',
      storyParagraphs: [
        'Celebrated over four days—Bhogi, Thai Pongal, Mattu Pongal, and Kaanum Pongal—this ancient Tamil harvest festival honors Surya (the Sun), fertile fields, and farm cattle.',
        'Doorways are adorned with intricate rice-flour kolam patterns, fresh turmeric stalks, and sugarcane, while neighbors share sweet sakkarai pongal and ven pongal.',
      ],
      highlights: [
        'Four-day cycle: Bhogi to Kaanum Pongal',
        'Clay-pot rice boiling ritual at sunrise',
        'Rice-flour Kolam & Jallikattu/Mattu Pongal',
      ],
    ),
    HeritageItem(
      id: 'ta-deepavali',
      title: 'Deepavali: Dawn Lamps & Renewal',
      subtitle: 'Festival of Lights celebrated with Ganga Snanam and vilakku',
      region: 'Tamil Culture',
      stateName: 'Tamil Nadu',
      era: 'Living Heritage',
      yearLabel: 'Aippasi (Oct–Nov)',
      readMinutes: 4,
      category: HeritageCategory.festivals,
      summary:
          'In Tamil homes, Deepavali begins before sunrise with a traditional sesame-oil bath, new garments, brass kuthuvilakku lamps, and festive sweets.',
      storyParagraphs: [
        'Commemorating the triumph of light and dharma over darkness, Tamil Deepavali centers on early-morning Ganga Snanam—applying warm gingelly oil and herbal shikakai before bathing.',
        'Elders bless younger family members with puthu thuni (new clothes), rows of clay agal lamps glow along courtyards, and kitchens brim with adhirasam, murukku, and mysore pak.',
      ],
      highlights: [
        'Pre-dawn sesame-oil Ganga Snanam',
        'Brass kuthuvilakku & clay agal lamps',
        'Traditional sweets: adhirasam & murukku',
      ],
    ),
    HeritageItem(
      id: 'ta-onam',
      title: 'Onam: Harvest & Floral Welcome',
      subtitle: 'Ten days of Athapookkalam, Onasadya, and community joy',
      region: 'South India & Tamil Border',
      stateName: 'Kerala & Tamil Nadu',
      era: 'Living Heritage',
      yearLabel: 'Avani / Chingam (Aug–Sep)',
      readMinutes: 4,
      category: HeritageCategory.festivals,
      summary:
          'Welcoming the golden era of King Mahabali, homes bloom with concentric flower carpets (Athapookkalam) and gather for the 26-dish Onasadya feast.',
      storyParagraphs: [
        'Deeply cherished across Kerala and Tamil Nadu’s western and southern districts, Onam celebrates harvest abundance, egalitarian harmony, and hospitality.',
        'Each morning for ten days, families add fresh petals to the pookkalam courtyard mandala before sharing avial, parippu, payasam, and banana chips served on fresh plantain leaves.',
      ],
      highlights: [
        'Athapookkalam concentric flower mandalas',
        'Onasadya multi-course banana-leaf feast',
        'Vallam Kali snake boat races & Thiruvathira',
      ],
    ),
    HeritageItem(
      id: 'ta-karthigai-deepam',
      title: 'Karthigai Deepam: Beacon of Light',
      subtitle: 'Ancient Tamil festival of lamps older than Sangam poetry',
      region: 'Tamil Culture',
      stateName: 'Tamil Nadu',
      era: 'Ancient – Present',
      yearLabel: 'Karthigai (Nov–Dec)',
      readMinutes: 3,
      category: HeritageCategory.traditions,
      summary:
          'Mentioned in Sangam literature, Karthigai Deepam illuminates every threshold with rows of clay oil lamps and the giant beacon atop Tiruvannamalai.',
      storyParagraphs: [
        'On the full-moon evening when the moon aligns with the Krittika (Karthigai) constellation, homes light dozens of earthen agal vilakku lamps from dusk onward.',
        'At Tiruvannamalai’s Arunachaleswarar Temple, a massive cauldron of ghee and camphor is lit atop the sacred hill, visible for miles across the plains.',
      ],
      highlights: [
        'Referenced in classical Sangam texts',
        'Maha Deepam atop Arunachala Hill',
        'Poriyurundai (puffed-rice jaggery) treats',
      ],
    ),
    HeritageItem(
      id: 'ta-puthandu',
      title: 'Puthandu: Tamil New Year',
      subtitle: 'Welcoming Chithirai with Kanni and six-flavored pachadi',
      region: 'Tamil Culture',
      stateName: 'Tamil Nadu',
      era: 'Living Heritage',
      yearLabel: 'Chithirai 1 (Mid-April)',
      readMinutes: 3,
      category: HeritageCategory.traditions,
      summary:
          'Families wake to an auspicious Kanni tray of fruits, flowers, and gold, and prepare mango pachadi uniting all six tastes of life.',
      storyParagraphs: [
        'Puthandu marks the first day of the Tamil solar month Chithirai, a time for fresh beginnings, temple visits, and reading the annual Panchangam almanac.',
        'The signature dish—veppampoo and manga pachadi—blends sweet jaggery, sour raw mango, bitter neem blossoms, and spicy chili to symbolize embracing every season of life.',
      ],
      highlights: [
        'Kanni auspicious morning viewing',
        'Six-taste manga pachadi',
        'Panchangam reading & temple music',
      ],
    ),
    HeritageItem(
      id: 'ta-thaipusam',
      title: 'Thaipusam: Devotion & Kavadi',
      subtitle: 'Pilgrimage, temple drums, and golden-yellow processions',
      region: 'Tamil Culture',
      stateName: 'Tamil Nadu',
      era: 'Living Heritage',
      yearLabel: 'Thai Pusam (Jan–Feb)',
      readMinutes: 3,
      category: HeritageCategory.festivals,
      summary:
          'Observed on the full moon of Thai when the Pusam star rises, devotees carry decorated kavadis to hilltop shrines of Murugan.',
      storyParagraphs: [
        'Dressed in vibrant yellow and saffron, pilgrims walk together singing Thiruppugazh hymns to the rhythm of thavil and nadaswaram.',
        'Hilltop temples such as Palani and Marudhamalai welcome communities from across Tamil Nadu and the global Tamil diaspora.',
      ],
      highlights: [
        'Decorated peacock-feather kavadi',
        'Nadaswaram & thavil temple music',
        'Celebrated in Tamil Nadu & global diaspora',
      ],
    ),
  ];
}
