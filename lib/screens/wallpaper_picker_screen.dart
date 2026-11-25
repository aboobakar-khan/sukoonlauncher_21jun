import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/l10n.dart';
import '../providers/theme_provider.dart';
import '../providers/wallpaper_provider.dart';
import '../utils/arabic_text_utils.dart';
import '../widgets/swipe_back_wrapper.dart';
import '../widgets/year_dots_wallpaper.dart';

/// Wallpaper Picker Screen
class WallpaperPickerScreen extends ConsumerWidget {
  const WallpaperPickerScreen({super.key});

  // ── Grouped wallpaper sections ──────────────────────────────────────────────
  static const _darkSection = [WallpaperType.black, WallpaperType.darkGradient];

  static const _gradientSection = [
    WallpaperType.desertGradient,
    WallpaperType.blueGradient,
    WallpaperType.purpleGradient,
    WallpaperType.redGradient,
    WallpaperType.greenGradient,
    WallpaperType.leafGreenGradient,
    WallpaperType.oceanTealGradient,
    WallpaperType.mintGradient,
    WallpaperType.lavenderGradient,
    WallpaperType.roseGoldGradient,
    WallpaperType.dustyRoseGradient,
    WallpaperType.sunsetPeachGradient,
    WallpaperType.beigeGradient,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentWallpaper = ref.watch(wallpaperProvider);
    // NOTE: wallpaper picker doesn't watch themeColorProvider directly
    // but we need isLight for the UI chrome (bg, headers, text)
    // Importing theme_provider to read isLight
    final themeColor = ref.watch(themeColorProvider);
    final isLight = themeColor.isLight;
    final bgColor = isLight ? const Color(0xFFF5F5F5) : Colors.black;
    final primaryText = isLight ? const Color(0xFF0D0D0D) : Colors.white;

    return SwipeBackWrapper(
      child: Scaffold(
        backgroundColor: bgColor,
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              // Header
              SliverToBoxAdapter(
                child: _buildHeader(context, primaryText: primaryText),
              ),

              // Dark & Minimal
              _buildSectionHeader(
                context,
                context.l10n.wallpaperSectionDarkMinimal,
                primaryText: primaryText,
              ),
              _buildWallpaperGrid(
                context,
                ref,
                _darkSection,
                currentWallpaper,
                primaryText: primaryText,
              ),

              // Color Gradients
              _buildSectionHeader(
                context,
                context.l10n.wallpaperSectionColorGradients,
                primaryText: primaryText,
              ),
              _buildWallpaperGrid(
                context,
                ref,
                _gradientSection,
                currentWallpaper,
                primaryText: primaryText,
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 32)),
            ],
          ),
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildSectionHeader(
    BuildContext context,
    String label, {
    required Color primaryText,
  }) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(20, 24, 20, 8),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 2.5),
            color: primaryText.withValues(alpha: 0.35),
          ),
        ),
      ),
    );
  }

  SliverPadding _buildWallpaperGrid(
    BuildContext context,
    WidgetRef ref,
    List<WallpaperType> wallpapers,
    WallpaperType currentWallpaper, {
    required Color primaryText,
  }) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate((context, index) {
          final wallpaper = wallpapers[index];
          final isSelected = wallpaper == currentWallpaper;
          return _buildWallpaperCard(
            context,
            ref,
            wallpaper,
            isSelected,
            primaryText: primaryText,
          );
        }, childCount: wallpapers.length),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, {required Color primaryText}) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Icon(
              Icons.arrow_back,
              color: primaryText.withValues(alpha: 0.7),
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Text(
            context.l10n.wallpaperHeader,
            style: TextStyle(
              fontSize: 20,
              letterSpacing: ArabicTextUtils.safeLetterSpacing(context, 4),
              fontWeight: FontWeight.w300,
              color: primaryText.withValues(alpha: 0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWallpaperCard(
    BuildContext context,
    WidgetRef ref,
    WallpaperType wallpaper,
    bool isSelected, {
    required Color primaryText,
  }) {
    return GestureDetector(
      onTap: () => ref.read(wallpaperProvider.notifier).setWallpaper(wallpaper),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? primaryText.withValues(alpha: 0.6)
                : primaryText.withValues(alpha: 0.15),
            width: isSelected ? 3 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Wallpaper preview
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: (wallpaper != WallpaperType.yearDots)
                      ? _getWallpaperGradient(wallpaper)
                      : null,
                  color: (wallpaper == WallpaperType.yearDots)
                      ? Colors.black
                      : null,
                ),
                child: wallpaper == WallpaperType.yearDots
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: const YearDotsPreview(),
                      )
                    : null,
              ),
            ),
            // Wallpaper info
            Container(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          context.l10n.wallpaperName(wallpaper),
                          style: TextStyle(
                            color: primaryText.withValues(alpha: 0.9),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            letterSpacing: ArabicTextUtils.safeLetterSpacing(
                              context,
                              0.5,
                            ),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isSelected)
                        Icon(
                          Icons.check_circle,
                          color: primaryText.withValues(alpha: 0.8),
                          size: 18,
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.l10n.wallpaperDescription(wallpaper),
                    style: TextStyle(
                      color: primaryText.withValues(alpha: 0.4),
                      fontSize: 11,
                      letterSpacing: ArabicTextUtils.safeLetterSpacing(
                        context,
                        0.3,
                      ),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  LinearGradient _getWallpaperGradient(WallpaperType wallpaper) {
    switch (wallpaper) {
      case WallpaperType.black:
        return const LinearGradient(colors: [Colors.black, Colors.black]);
      case WallpaperType.darkGradient:
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF0a0a0a),
            const Color(0xFF1a1a1a),
            Colors.black,
          ],
        );
      case WallpaperType.desertGradient:
        // 🌙 Desert gradient preview
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1A150D),
            const Color(0xFF2A1F12),
            Colors.black,
          ],
        );
      case WallpaperType.blueGradient:
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF0d1b2a),
            const Color(0xFF1b263b),
            Colors.black,
          ],
        );
      case WallpaperType.purpleGradient:
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1a0a2e),
            const Color(0xFF16213e),
            Colors.black,
          ],
        );
      case WallpaperType.redGradient:
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF2d0a0a),
            const Color(0xFF1a0a0a),
            Colors.black,
          ],
        );
      case WallpaperType.greenGradient:
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF0a2d0a),
            const Color(0xFF0a1a0a),
            Colors.black,
          ],
        );
      case WallpaperType.customImage:
        return const LinearGradient(colors: [Colors.black, Colors.black]);
      case WallpaperType.islamicNamazMat:
      case WallpaperType.islamicInshallah:
      case WallpaperType.islamicFlag:
      case WallpaperType.islamicQuranDark:
      case WallpaperType.yearDots:
        return const LinearGradient(colors: [Colors.black, Colors.black]);

      // ── Aesthetic light-toned gradients ──
      case WallpaperType.leafGreenGradient:
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF0D1F0D),
            const Color(0xFF1A3A1A),
            const Color(0xFF071007),
          ],
        );
      case WallpaperType.beigeGradient:
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1F1A12),
            const Color(0xFF302818),
            const Color(0xFF0D0B07),
          ],
        );
      case WallpaperType.roseGoldGradient:
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF2A1A1A),
            const Color(0xFF3A2222),
            const Color(0xFF0D0808),
          ],
        );
      case WallpaperType.lavenderGradient:
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1A142A),
            const Color(0xFF251C3A),
            const Color(0xFF0A0810),
          ],
        );
      case WallpaperType.oceanTealGradient:
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF0A1F1F),
            const Color(0xFF0F2D2A),
            const Color(0xFF050E0E),
          ],
        );
      case WallpaperType.sunsetPeachGradient:
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF2A1810),
            const Color(0xFF3A2215),
            const Color(0xFF0D0905),
          ],
        );
      case WallpaperType.mintGradient:
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF0D2018),
            const Color(0xFF143025),
            const Color(0xFF060E0A),
          ],
        );
      case WallpaperType.dustyRoseGradient:
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF221418),
            const Color(0xFF301C22),
            const Color(0xFF0D080A),
          ],
        );
    }
  }
}
