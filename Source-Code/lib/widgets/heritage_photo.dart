import 'package:flutter/material.dart';

/// Displays a network photograph with a loading shimmer placeholder,
/// offline/error fallback, optional attribution, and tap-to-zoom full-screen view.
class HeritagePhoto extends StatelessWidget {
  final String imageUrl;
  final double? height;
  final double? width;
  final BoxFit fit;
  final Color fallbackColor;
  final IconData fallbackIcon;
  final BorderRadius? borderRadius;
  final String? attribution;
  final bool enableFullScreen;
  final int? cacheWidth;
  final int? cacheHeight;

  const HeritagePhoto({
    super.key,
    required this.imageUrl,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.fallbackColor = const Color(0xFF1B2A4A),
    this.fallbackIcon = Icons.temple_hindu_rounded,
    this.borderRadius,
    this.attribution,
    this.enableFullScreen = true,
    this.cacheWidth = 800,
    this.cacheHeight,
  });

  void _openFullScreen(BuildContext context) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.92),
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(12),
          child: Stack(
            children: [
              Center(
                child: InteractiveViewer(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => Icon(
                        fallbackIcon,
                        size: 72,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: IconButton.filled(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded),
                ),
              ),
              if (attribution != null)
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.65),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      attribution!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget img = Image.network(
      imageUrl,
      height: height,
      width: width,
      fit: fit,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                fallbackColor.withValues(alpha: 0.12),
                fallbackColor.withValues(alpha: 0.24),
                fallbackColor.withValues(alpha: 0.12),
              ],
            ),
          ),
          child: Center(
            child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.2,
                color: fallbackColor,
              ),
            ),
          ),
        );
      },
      errorBuilder: (_, __, ___) => Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              fallbackColor.withValues(alpha: 0.85),
              fallbackColor.withValues(alpha: 0.55),
            ],
          ),
        ),
        child: Center(
          child: Icon(
            fallbackIcon,
            size: 40,
            color: Colors.white.withValues(alpha: 0.8),
          ),
        ),
      ),
    );

    if (borderRadius != null) {
      img = ClipRRect(borderRadius: borderRadius!, child: img);
    }

    if (enableFullScreen) {
      return GestureDetector(
        onTap: () => _openFullScreen(context),
        child: img,
      );
    }
    return img;
  }
}
