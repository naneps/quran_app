import 'package:equatable/equatable.dart';
import 'package:quran_app/domain/entities/ayah_entity.dart';
import 'package:quran_app/domain/entities/surah_entity.dart';

abstract class PlayerEvent extends Equatable {
  const PlayerEvent();

  @override
  List<Object?> get props => [];
}

/// User tapped a Surah to play
class PlaySurahEvent extends PlayerEvent {
  final SurahEntity surah;
  final List<SurahEntity> allSurahs; // Pass all surahs to enable skipping

  const PlaySurahEvent({required this.surah, required this.allSurahs});

  @override
  List<Object?> get props => [surah, allSurahs];
}

/// User tapped Pause button
class PausePlayerEvent extends PlayerEvent {}

/// User tapped Resume/Play button while paused
class ResumePlayerEvent extends PlayerEvent {}

/// User tapped Stop / back button
class StopPlayerEvent extends PlayerEvent {}

/// User moved the seek slider — called on slider onChanged
class SeekPlayerEvent extends PlayerEvent {
  final Duration position;
  const SeekPlayerEvent(this.position);

  @override
  List<Object?> get props => [position];
}

/// User clicked skip next
class NextSurahEvent extends PlayerEvent {}

/// User clicked skip previous
class PreviousSurahEvent extends PlayerEvent {}

/// User changed the reciter edition
class ChangeReciterEvent extends PlayerEvent {
  final String reciterId;
  const ChangeReciterEvent(this.reciterId);

  @override
  List<Object?> get props => [reciterId];
}

/// Internal: fired by audioPlayer.positionStream subscription
class PlayerPositionChangedEvent extends PlayerEvent {
  final Duration position;
  final Duration duration;
  final AyahEntity? currentAyah;

  const PlayerPositionChangedEvent({
    required this.position,
    required this.duration,
    this.currentAyah,
  });

  @override
  List<Object?> get props => [position, duration, currentAyah];
}
