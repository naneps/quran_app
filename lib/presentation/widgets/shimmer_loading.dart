import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:quran_app/core/theme/app_theme.dart';

/// A base shimmer wrapper that adapts to light/dark theme.
class ShimmerLoading extends StatelessWidget {
  final Widget child;
  final bool enabled;

  const ShimmerLoading({
    super.key,
    required this.child,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Dark theme shimmer colors (subtle on dark surface)
    final baseColor = isDark
        ? AppTheme.surfaceColor.withValues(alpha: 0.6)
        : const Color(0xFFE8E8E8);
    final highlightColor = isDark
        ? AppTheme.surfaceColorLight.withValues(alpha: 0.8)
        : const Color(0xFFF5F5F5);

    if (!enabled) return child;

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      period: const Duration(milliseconds: 1200),
      child: child,
    );
  }
}

/// A simple rounded rectangle shimmer placeholder.
class ShimmerBox extends StatelessWidget {
  final double width;
  final double height;
  final BorderRadius? borderRadius;

  const ShimmerBox({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = isDark
        ? AppTheme.textPrimaryColor.withValues(alpha: 0.08)
        : Colors.black.withValues(alpha: 0.06);

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: borderRadius ?? BorderRadius.circular(8),
      ),
    );
  }
}

/// Shimmer skeleton that mimics a single SurahListItem card.
class SurahListItemShimmer extends StatelessWidget {
  const SurahListItemShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? AppTheme.surfaceColor : Colors.white;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      color: cardColor,
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark
                ? const Color(0xFF1F322D)
                : const Color(0xFFE2E8E6),
            width: 1,
          ),
        ),
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              // Circle index shimmer
              const ShimmerBox(
                width: 40,
                height: 40,
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
              const SizedBox(width: 16),

              // Main text content
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // English name (longer)
                    ShimmerBox(width: 140, height: 18),
                    SizedBox(height: 8),
                    // Translation + ayah count (shorter)
                    Row(
                      children: [
                        ShimmerBox(width: 90, height: 14),
                        SizedBox(width: 8),
                        ShimmerBox(width: 50, height: 14),
                      ],
                    ),
                  ],
                ),
              ),

              // Right side: Arabic name + badge
              const Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  ShimmerBox(width: 52, height: 20),
                  SizedBox(height: 8),
                  ShimmerBox(
                    width: 48,
                    height: 18,
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                ],
              ),

              const SizedBox(width: 12),
              // Play icon placeholder
              const ShimmerBox(
                width: 26,
                height: 26,
                borderRadius: BorderRadius.all(Radius.circular(13)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Shimmer list for Surah list loading state.
/// Shows 8 skeleton items to simulate loading.
class SurahListShimmer extends StatelessWidget {
  const SurahListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: 8,
      itemBuilder: (context, index) {
        return const ShimmerLoading(
          child: SurahListItemShimmer(),
        );
      },
    );
  }
}

/// Shimmer skeleton for the Ayah detail area in PlayerPage.
class AyahDetailShimmer extends StatelessWidget {
  const AyahDetailShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Arabic line (centered, wider)
        Center(
          child: ShimmerBox(
            width: 260,
            height: 28,
            borderRadius: BorderRadius.all(Radius.circular(6)),
          ),
        ),
        SizedBox(height: 20),

        // Second Arabic line (slightly shorter)
        Center(
          child: ShimmerBox(
            width: 200,
            height: 28,
            borderRadius: BorderRadius.all(Radius.circular(6)),
          ),
        ),
        SizedBox(height: 28),

        // Latin transliteration
        Center(
          child: ShimmerBox(
            width: 220,
            height: 18,
            borderRadius: BorderRadius.all(Radius.circular(4)),
          ),
        ),
        SizedBox(height: 12),

        // Another latin line
        Center(
          child: ShimmerBox(
            width: 180,
            height: 18,
            borderRadius: BorderRadius.all(Radius.circular(4)),
          ),
        ),
        SizedBox(height: 24),

        // Translation line
        Center(
          child: ShimmerBox(
            width: 240,
            height: 16,
            borderRadius: BorderRadius.all(Radius.circular(4)),
          ),
        ),
        SizedBox(height: 8),

        Center(
          child: ShimmerBox(
            width: 170,
            height: 16,
            borderRadius: BorderRadius.all(Radius.circular(4)),
          ),
        ),

        SizedBox(height: 32),

        // Ayah counter placeholder
        Center(
          child: ShimmerBox(
            width: 110,
            height: 12,
            borderRadius: BorderRadius.all(Radius.circular(3)),
          ),
        ),
      ],
    );
  }
}
