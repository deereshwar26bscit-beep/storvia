enum TimelineCategory {
  all('All', 'அனைத்தும்'),
  ancient('Ancient', 'பண்டைய காலம்'),
  kingdoms('Kingdoms', 'பேரரசுகள்'),
  architecture('Architecture', 'கட்டிடக்கலை'),
  literature('Literature', 'இலக்கியம்'),
  tamilHeritage('Tamil Heritage', 'தமிழ் மரபு'),
  festivalsAndArts('Festivals & Arts', 'விழாக்கள் & கலை');

  final String label;
  final String labelTa;

  const TimelineCategory(this.label, this.labelTa);
}

class TimelineEntry {
  final String id;
  final int sortYear;
  final String yearLabel;
  final String title;
  final String titleTa;
  final String location;
  final String locationTa;
  final TimelineCategory category;
  final String description;
  final String descriptionTa;
  final String imageUrl;
  final String attribution;

  const TimelineEntry({
    required this.id,
    required this.sortYear,
    required this.yearLabel,
    required this.title,
    required this.titleTa,
    required this.location,
    required this.locationTa,
    required this.category,
    required this.description,
    required this.descriptionTa,
    required this.imageUrl,
    this.attribution = 'Unsplash Cultural Archive',
  });
}
