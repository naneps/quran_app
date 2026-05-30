import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart' hide PlayerState;
import 'package:rxdart/rxdart.dart';
import 'package:quran_app/core/constants/api_constants.dart';
import 'package:quran_app/domain/entities/ayah_entity.dart';
import 'package:quran_app/domain/entities/surah_entity.dart';
import 'package:quran_app/domain/usecases/get_surah_audio_usecase.dart';
import 'package:quran_app/presentation/blocs/player/player_event.dart';
import 'package:quran_app/presentation/blocs/player/player_state.dart';

class PlayerBloc extends Bloc<PlayerEvent, PlayerState> {
  final GetSurahAudioUseCase getSurahAudioUseCase;
  final AudioPlayer audioPlayer;

  StreamSubscription? _positionSubscription;
  StreamSubscription? _processingStateSubscription;

  List<SurahEntity> _allSurahs = [];
  SurahEntity? _currentSurah;
  List<AyahEntity> _currentAyahs = [];
  String _currentEdition = ApiConstants.defaultEdition;

  PlayerBloc({required this.getSurahAudioUseCase, required this.audioPlayer})
    : super(PlayerInitial()) {
    on<PlaySurahEvent>(_onPlaySurah);
    on<PausePlayerEvent>(_onPause);
    on<ResumePlayerEvent>(_onResume);
    on<StopPlayerEvent>(_onStop);
    on<SeekPlayerEvent>(_onSeek);
    on<NextSurahEvent>(_onNextSurah);
    on<PreviousSurahEvent>(_onPreviousSurah);
    on<ChangeReciterEvent>(_onChangeReciter);
    on<PlayerPositionChangedEvent>(_onPositionChanged);

    // Subscribe to combined position, duration, and index streams
    _positionSubscription =
        Rx.combineLatest3<
              Duration,
              Duration?,
              int?,
              PlayerPositionChangedEvent
            >(
              audioPlayer.positionStream,
              audioPlayer.durationStream,
              audioPlayer.currentIndexStream,
              (position, duration, currentIndex) {
                AyahEntity? currentAyah;
                if (currentIndex != null &&
                    currentIndex >= 0 &&
                    currentIndex < _currentAyahs.length) {
                  currentAyah = _currentAyahs[currentIndex];
                }
                return PlayerPositionChangedEvent(
                  position: position,
                  duration: duration ?? Duration.zero,
                  currentAyah: currentAyah,
                );
              },
            )
            .listen((event) => add(event));

    // Handle playlist completion (auto-stop)
    _processingStateSubscription = audioPlayer.processingStateStream.listen((
      state,
    ) {
      if (state == ProcessingState.completed) {
        add(StopPlayerEvent());
      }
    });
  }

  Future<void> _onPlaySurah(
    PlaySurahEvent event,
    Emitter<PlayerState> emit,
  ) async {
    emit(PlayerLoading(event.surah));
    _currentSurah = event.surah;
    _allSurahs = event.allSurahs;
    _currentAyahs = []; // Reset current ayahs list before network call

    try {
      final ayahs = await getSurahAudioUseCase(
        event.surah.number,
        edition: _currentEdition,
      );
      _currentAyahs = ayahs;

      final playlist = ConcatenatingAudioSource(
        useLazyPreparation: true,
        children: ayahs
            .map((ayah) => AudioSource.uri(Uri.parse(ayah.audioUrl), tag: ayah))
            .toList(),
      );

      await audioPlayer.setAudioSource(playlist);
      await audioPlayer.play();
    } catch (e) {
      emit(PlayerError('Failed to load audio: ${e.toString()}'));
    }
  }

  Future<void> _onPause(
    PausePlayerEvent event,
    Emitter<PlayerState> emit,
  ) async {
    await audioPlayer.pause();
    final currentState = state;
    if (currentState is PlayerPlaying) {
      emit(
        PlayerPaused(
          surah: currentState.surah,
          position: currentState.position,
          duration: currentState.duration,
          currentAyah: currentState.currentAyah,
        ),
      );
    }
  }

  Future<void> _onResume(
    ResumePlayerEvent event,
    Emitter<PlayerState> emit,
  ) async {
    await audioPlayer.play();
    final currentState = state;
    if (currentState is PlayerPaused) {
      emit(
        PlayerPlaying(
          surah: currentState.surah,
          position: currentState.position,
          duration: currentState.duration,
          currentAyah: currentState.currentAyah,
        ),
      );
    }
  }

  Future<void> _onStop(StopPlayerEvent event, Emitter<PlayerState> emit) async {
    await audioPlayer.stop();
    _currentSurah = null;
    _currentAyahs = [];
    emit(PlayerStopped());
  }

  Future<void> _onSeek(SeekPlayerEvent event, Emitter<PlayerState> emit) async {
    await audioPlayer.seek(event.position);
  }

  void _onNextSurah(NextSurahEvent event, Emitter<PlayerState> emit) {
    if (_currentSurah == null || _allSurahs.isEmpty) return;
    final currentIndex = _allSurahs.indexWhere(
      (s) => s.number == _currentSurah!.number,
    );
    if (currentIndex != -1 && currentIndex < _allSurahs.length - 1) {
      add(
        PlaySurahEvent(
          surah: _allSurahs[currentIndex + 1],
          allSurahs: _allSurahs,
        ),
      );
    }
  }

  void _onPreviousSurah(PreviousSurahEvent event, Emitter<PlayerState> emit) {
    if (_currentSurah == null || _allSurahs.isEmpty) return;
    final currentIndex = _allSurahs.indexWhere(
      (s) => s.number == _currentSurah!.number,
    );
    if (currentIndex > 0) {
      add(
        PlaySurahEvent(
          surah: _allSurahs[currentIndex - 1],
          allSurahs: _allSurahs,
        ),
      );
    }
  }

  void _onChangeReciter(ChangeReciterEvent event, Emitter<PlayerState> emit) {
    _currentEdition = event.reciterId;
    if (_currentSurah != null) {
      add(PlaySurahEvent(surah: _currentSurah!, allSurahs: _allSurahs));
    }
  }

  void _onPositionChanged(
    PlayerPositionChangedEvent event,
    Emitter<PlayerState> emit,
  ) {
    if (_currentSurah == null) return;

    if (state is PlayerLoading ||
        state is PlayerPlaying ||
        state is PlayerPaused) {
      if (audioPlayer.playing) {
        emit(
          PlayerPlaying(
            surah: _currentSurah!,
            position: event.position,
            duration: event.duration,
            currentAyah: event.currentAyah,
          ),
        );
      } else {
        emit(
          PlayerPaused(
            surah: _currentSurah!,
            position: event.position,
            duration: event.duration,
            currentAyah: event.currentAyah,
          ),
        );
      }
    }
  }

  @override
  Future<void> close() {
    _positionSubscription?.cancel();
    _processingStateSubscription?.cancel();
    audioPlayer.dispose();
    return super.close();
  }
}
