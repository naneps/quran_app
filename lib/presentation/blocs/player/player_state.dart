import 'package:equatable/equatable.dart';
import 'package:quran_app/domain/entities/ayah_entity.dart';
import 'package:quran_app/domain/entities/surah_entity.dart';

abstract class PlayerState extends Equatable {
  const PlayerState();

  @override
  List<Object?> get props => [];
}

/// No Surah selected yet
class PlayerInitial extends PlayerState {}

/// Fetching audio URLs from API / buffering
class PlayerLoading extends PlayerState {
  final SurahEntity surah;
  const PlayerLoading(this.surah);

  @override
  List<Object?> get props => [surah];
}

/// Audio is actively playing
class PlayerPlaying extends PlayerState {
  final SurahEntity surah;
  final Duration position;
  final Duration duration;
  final AyahEntity? currentAyah;

  const PlayerPlaying({
    required this.surah,
    required this.position,
    required this.duration,
    this.currentAyah,
  });

  @override
  List<Object?> get props => [surah, position, duration, currentAyah];

  /// Progress as 0.0–1.0 for slider value
  double get progress => duration.inMilliseconds > 0
      ? (position.inMilliseconds / duration.inMilliseconds).clamp(0.0, 1.0)
      : 0.0;
}

/// Audio is paused mid-playback
class PlayerPaused extends PlayerState {
  final SurahEntity surah;
  final Duration position;
  final Duration duration;
  final AyahEntity? currentAyah;

  const PlayerPaused({
    required this.surah,
    required this.position,
    required this.duration,
    this.currentAyah,
  });

  @override
  List<Object?> get props => [surah, position, duration, currentAyah];

  double get progress => duration.inMilliseconds > 0
      ? (position.inMilliseconds / duration.inMilliseconds).clamp(0.0, 1.0)
      : 0.0;
}

/// Playback finished or stopped
class PlayerStopped extends PlayerState {}

/// An error occurred (network, decode, etc.)
class PlayerError extends PlayerState {
  final String message;
  const PlayerError(this.message);

  @override
  List<Object?> get props => [message];
}
