import 'package:flutter/material.dart';
import 'package:quran_app/core/theme/app_theme.dart';
import 'package:quran_app/domain/entities/surah_entity.dart';

class SurahListItem extends StatelessWidget {
  final SurahEntity surah;
  final VoidCallback onTap;
  final bool isPlaying;

  const SurahListItem({
    super.key,
    required this.surah,
    required this.onTap,
    this.isPlaying = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onSurfaceColor = isDark ? AppTheme.textPrimaryColor : const Color(0xFF1E2826);
    final bodyTextColor = isDark ? AppTheme.textSecondaryColor : const Color(0xFF546E7A);
    final indexNumberColor = isDark ? AppTheme.textPrimaryColor : AppTheme.primaryColor;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: isPlaying ? 8 : 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: isPlaying
              ? const LinearGradient(
                  colors: [AppTheme.primaryColor, AppTheme.primaryLight],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                // Surah Index Number
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isPlaying
                        ? AppTheme.accentColor
                        : AppTheme.primaryColor.withOpacity(0.15),
                    border: Border.all(
                      color: isPlaying ? Colors.white : AppTheme.primaryLight,
                      width: 1.5,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      surah.number.toString(),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isPlaying ? Colors.black87 : indexNumberColor,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),

                // Surah Metadata (English name, translation, ayah count)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        surah.englishName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: isPlaying ? Colors.white : onSurfaceColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              surah.englishNameTranslation,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: isPlaying
                                        ? Colors.white.withOpacity(0.8)
                                        : bodyTextColor,
                                  ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '•',
                            style: TextStyle(
                              color: isPlaying
                                  ? Colors.white.withOpacity(0.6)
                                  : bodyTextColor,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${surah.numberOfAyahs} Ayahs',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: isPlaying
                                      ? Colors.white.withOpacity(0.8)
                                      : bodyTextColor,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Right side: Arabic name + type badge + play icon
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      surah.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.accentColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: isPlaying
                            ? Colors.black26
                            : AppTheme.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        surah.revelationType,
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: isPlaying ? Colors.white : bodyTextColor,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(width: 12),
                Icon(
                  isPlaying
                      ? Icons.pause_circle_filled
                      : Icons.play_circle_fill,
                  color: isPlaying ? Colors.white : AppTheme.primaryLight,
                  size: 26,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
