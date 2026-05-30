import 'package:flutter/material.dart';
import 'package:quran_app/core/theme/app_theme.dart';
import 'package:quran_app/core/utils/duration_formatter.dart';

class ProgressBarWidget extends StatefulWidget {
  final Duration position;
  final Duration duration;
  final ValueChanged<double> onSeek; // Slider callback mapping 0.0–1.0
  final bool enabled;

  const ProgressBarWidget({
    super.key,
    required this.position,
    required this.duration,
    required this.onSeek,
    this.enabled = true,
  });

  @override
  State<ProgressBarWidget> createState() => _ProgressBarWidgetState();
}

class _ProgressBarWidgetState extends State<ProgressBarWidget> {
  double? _dragValue;

  @override
  Widget build(BuildContext context) {
    final duration = widget.duration;
    final position = widget.position;

    double progress = 0.0;
    if (duration.inMilliseconds > 0) {
      progress = (position.inMilliseconds / duration.inMilliseconds).clamp(
        0.0,
        1.0,
      );
    }

    // Calculate position to display, showing the drag target position if dragging
    final displayPosition = _dragValue != null && duration.inMilliseconds > 0
        ? Duration(
            milliseconds: (_dragValue! * duration.inMilliseconds).round(),
          )
        : position;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Slider(
            value: _dragValue ?? progress,
            onChanged: widget.enabled
                ? (value) {
                    setState(() {
                      _dragValue = value;
                    });
                  }
                : null,
            onChangeEnd: widget.enabled
                ? (value) {
                    widget.onSeek(value);
                    setState(() {
                      _dragValue = null;
                    });
                  }
                : null,
            min: 0.0,
            max: 1.0,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  DurationFormatter.format(displayPosition),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: _dragValue != null
                        ? AppTheme.accentColor
                        : AppTheme.textSecondaryColor,
                    fontWeight: _dragValue != null
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
                Text(
                  DurationFormatter.format(duration),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
