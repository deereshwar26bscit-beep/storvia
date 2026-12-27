import 'package:flutter/material.dart';
import '../data/passport_seed.dart';
import '../models/passport_destination.dart';
import '../widgets/heritage_photo.dart';

class PassportScreen extends StatefulWidget {
  final int bookmarkedCount;

  const PassportScreen({
    super.key,
    required this.bookmarkedCount,
  });

  @override
  State<PassportScreen> createState() => _PassportScreenState();
}

class _PassportScreenState extends State<PassportScreen> {
  final Set<String> _exploredIds = {};
  String _selectedRegion = 'All';
  bool _isTamil = false;

  static const _regions = [
    'All',
    'South',
    'North',
    'West',
    'East',
    'Central',
    'Northeast',
    'UT',
  ];

  List<PassportDestination> get _filteredDestinations {
    if (_selectedRegion == 'All') return PassportSeed.destinations;
    return PassportSeed.destinations
        .where((d) => d.region == _selectedRegion)
        .toList();
  }

  void _toggleExplored(String id) {
    setState(() {
      if (_exploredIds.contains(id)) {
        _exploredIds.remove(id);
      } else {
        _exploredIds.add(id);
      }
    });
  }

  List<String> get _achievements {
    final list = <String>[];
    if (_exploredIds.isNotEmpty) {
      list.add(_isTamil ? 'முதல் முத்திரை' : 'First Stamp');
    }
    if (_exploredIds.length >= 5) {
      list.add(_isTamil ? '5 மாநிலங்கள்' : '5 States Explored');
    }
    if (_exploredIds.length >= 15) {
      list.add(_isTamil ? 'பண்பாட்டுப் பயணி' : 'Cultural Voyager');
    }
    if (_exploredIds.length == PassportSeed.destinations.length) {
      list.add(_isTamil ? 'பாரதப் பயணி' : 'Bharat Explorer');
    }
    return list;
  }

  void _openDestinationDetail(PassportDestination dest) {
    final theme = Theme.of(context);
    final explored = _exploredIds.contains(dest.id);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final isStamped = _exploredIds.contains(dest.id);
            return DraggableScrollableSheet(
              expand: false,
              initialChildSize: 0.78,
              minChildSize: 0.5,
              maxChildSize: 0.94,
              builder: (context, scrollController) {
                return ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        margin: const EdgeInsets.only(bottom: 14),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.outlineVariant,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    HeritagePhoto(
                      imageUrl: dest.imageUrl,
                      height: 190,
                      width: double.infinity,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      _isTamil ? dest.stateOrUtTa : dest.stateOrUt,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontFamily: 'serif',
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_isTamil ? dest.destinationNameTa : dest.destinationName} • ${dest.region}',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: const Color(0xFF9E3B24),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _isTamil ? dest.descriptionTa : dest.description,
                      style: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
                    ),
                    const SizedBox(height: 16),
                    _InfoRow(
                      icon: Icons.restaurant_rounded,
                      label: _isTamil ? 'பாரம்பரிய உணவு' : 'Traditional Food',
                      value: dest.traditionalFood,
                    ),
                    _InfoRow(
                      icon: Icons.celebration_rounded,
                      label: _isTamil ? 'திருவிழா' : 'Festival',
                      value: dest.festival,
                    ),
                    _InfoRow(
                      icon: Icons.checkroom_rounded,
                      label: _isTamil ? 'உடை' : 'Clothing',
                      value: dest.clothing,
                    ),
                    _InfoRow(
                      icon: Icons.palette_rounded,
                      label: _isTamil ? 'கலை & மரபு' : 'Arts & Heritage',
                      value: dest.artAndHeritage,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () {
                          _toggleExplored(dest.id);
                          setModalState(() {});
                        },
                        icon: Icon(
                          isStamped
                              ? Icons.verified_rounded
                              : Icons.approval_rounded,
                        ),
                        label: Text(
                          isStamped
                              ? (_isTamil ? 'பயணம் முடிந்தது ✓' : 'Explored (Stamped)')
                              : (_isTamil ? 'முத்திரை இடு' : 'Mark as Explored'),
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
    if (explored != _exploredIds.contains(dest.id)) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = PassportSeed.destinations.length;
    final progress = total == 0 ? 0.0 : _exploredIds.length / total;
    final list = _filteredDestinations;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isTamil ? 'பண்பாட்டு கடவுச்சீட்டு' : 'Cultural Passport'),
        actions: [
          TextButton.icon(
            onPressed: () => setState(() => _isTamil = !_isTamil),
            icon: const Icon(Icons.translate_rounded, size: 18),
            label: Text(_isTamil ? 'EN' : 'தமிழ்'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          // Passport Summary Card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1B2A4A), Color(0xFF2B4570)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.badge_rounded,
                        color: Color(0xFFD4AF37), size: 28),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _isTamil
                            ? 'இந்தியப் பண்பாட்டுக் கடவுச்சீட்டு'
                            : 'STORIVA Cultural Passport',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(8),
                  backgroundColor: Colors.white.withValues(alpha: 0.2),
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(Color(0xFFD4AF37)),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${_exploredIds.length} / $total ${_isTamil ? 'மாநிலங்கள்' : 'States & UTs'}',
                      style: const TextStyle(
                        color: Color(0xFFD4AF37),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '${widget.bookmarkedCount} ${_isTamil ? 'சேமித்த கதைகள்' : 'Saved Stories'}',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          if (_achievements.isNotEmpty) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final badge in _achievements)
                  Chip(
                    avatar: const Icon(
                      Icons.military_tech_rounded,
                      size: 18,
                      color: Color(0xFFD4AF37),
                    ),
                    label: Text(badge),
                  ),
              ],
            ),
          ],

          const SizedBox(height: 14),
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _regions.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final region = _regions[index];
                return FilterChip(
                  selected: _selectedRegion == region,
                  label: Text(region),
                  onSelected: (_) => setState(() => _selectedRegion = region),
                );
              },
            ),
          ),
          const SizedBox(height: 14),

          for (final dest in list) ...[
            Card(
              margin: const EdgeInsets.only(bottom: 14),
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: InkWell(
                onTap: () => _openDestinationDetail(dest),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        HeritagePhoto(
                          imageUrl: dest.imageUrl,
                          height: 140,
                          width: double.infinity,
                        ),
                        Positioned(
                          top: 10,
                          right: 10,
                          child: InkWell(
                            onTap: () => _toggleExplored(dest.id),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: _exploredIds.contains(dest.id)
                                    ? const Color(0xFF2E7D32)
                                    : const Color(0xFF1B2A4A)
                                        .withValues(alpha: 0.85),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    _exploredIds.contains(dest.id)
                                        ? Icons.verified_rounded
                                        : Icons.approval_rounded,
                                    color: Colors.white,
                                    size: 14,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    _exploredIds.contains(dest.id)
                                        ? (_isTamil ? 'முத்திரை' : 'Stamped')
                                        : (_isTamil ? 'குறி' : 'Stamp'),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _isTamil ? dest.stateOrUtTa : dest.stateOrUt,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${_isTamil ? dest.destinationNameTa : dest.destinationName} • ${dest.region}',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: const Color(0xFF9E3B24),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _isTamil ? dest.descriptionTa : dest.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: const Color(0xFF9E3B24)),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: theme.textTheme.bodyMedium,
                children: [
                  TextSpan(
                    text: '$label: ',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  TextSpan(text: value),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
