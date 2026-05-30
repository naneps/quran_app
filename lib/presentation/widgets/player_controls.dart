import 'package:flutter/material.dart';
import 'package:quran_app/core/theme/app_theme.dart';

class PlayerControls extends StatelessWidget {
  final bool isPlaying;
  final VoidCallback onPlay;
  final VoidCallback onPause;
  final VoidCallback onStop;
  final VoidCallback? onNext;
  final VoidCallback? onPrevious;

  const PlayerControls({
    super.key,
    required this.isPlaying,
    required this.onPlay,
    required this.onPause,
    required this.onStop,
    this.onNext,
    this.onPrevious,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Stop button
        IconButton(
          onPressed: onStop,
          iconSize: 28,
          color: AppTheme.textSecondaryColor,
          icon: const Icon(Icons.stop_rounded),
          tooltip: 'Stop Recitation',
        ),
        const SizedBox(width: 16),

        // Skip Previous
        IconButton(
          onPressed: onPrevious,
          iconSize: 32,
          color: onPrevious != null
              ? AppTheme.accentColor
              : AppTheme.textSecondaryColor.withOpacity(0.3),
          icon: const Icon(Icons.skip_previous_rounded),
          tooltip: 'Previous Surah',
        ),
        const SizedBox(width: 16),

        // Play/Pause button in a nice circular gold container
        GestureDetector(
          onTap: isPlaying ? onPause : onPlay,
          child: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.primaryColor,
              border: Border.all(color: AppTheme.accentColor, width: 2.5),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.accentColor.withOpacity(0.3),
                  blurRadius: 12,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Icon(
              isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
              color: AppTheme.accentColor,
              size: 40,
            ),
          ),
        ),
        const SizedBox(width: 16),

        // Skip Next
        IconButton(
          onPressed: onNext,
          iconSize: 32,
          color: onNext != null
              ? AppTheme.accentColor
              : AppTheme.textSecondaryColor.withOpacity(0.3),
          icon: const Icon(Icons.skip_next_rounded),
          tooltip: 'Next Surah',
        ),
        const SizedBox(width: 16),

        // Dummy placeholder to balance the stop button
        const SizedBox(width: 44),
      ],
    );
  }
}
