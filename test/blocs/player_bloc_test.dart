import 'dart:async';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:just_audio/just_audio.dart' hide PlayerState;
import 'package:mocktail/mocktail.dart';
import 'package:quran_app/domain/entities/ayah_entity.dart';
import 'package:quran_app/domain/entities/surah_entity.dart';
import 'package:quran_app/domain/usecases/get_surah_audio_usecase.dart';
import 'package:quran_app/presentation/blocs/player/player_bloc.dart';
import 'package:quran_app/presentation/blocs/player/player_event.dart';
import 'package:quran_app/presentation/blocs/player/player_state.dart';

class MockGetSurahAudioUseCase extends Mock implements GetSurahAudioUseCase {}

class MockAudioPlayer extends Mock implements AudioPlayer {}

void main() {
  late PlayerBloc bloc;
  late MockGetSurahAudioUseCase mockUseCase;
  late MockAudioPlayer mockAudioPlayer;

  setUpAll(() {
    registerFallbackValue(Uri());
    registerFallbackValue(ConcatenatingAudioSource(children: []));
    registerFallbackValue(Duration.zero);
  });

  setUp(() {
    mockUseCase = MockGetSurahAudioUseCase();
    mockAudioPlayer = MockAudioPlayer();

    // Stub streams
    when(
      () => mockAudioPlayer.positionStream,
    ).thenAnswer((_) => const Stream.empty());
    when(
      () => mockAudioPlayer.durationStream,
    ).thenAnswer((_) => const Stream.empty());
    when(
      () => mockAudioPlayer.currentIndexStream,
    ).thenAnswer((_) => const Stream.empty());
    when(
      () => mockAudioPlayer.processingStateStream,
    ).thenAnswer((_) => const Stream.empty());
    when(() => mockAudioPlayer.playing).thenReturn(false);
    when(
      () => mockAudioPlayer.processingState,
    ).thenReturn(ProcessingState.idle);

    // Stub methods
    when(
      () => mockAudioPlayer.setAudioSource(
        any(),
        initialIndex: any(named: 'initialIndex'),
        initialPosition: any(named: 'initialPosition'),
      ),
    ).thenAnswer((_) async => Duration.zero);
    when(() => mockAudioPlayer.play()).thenAnswer((_) async {});
    when(() => mockAudioPlayer.pause()).thenAnswer((_) async {});
    when(() => mockAudioPlayer.stop()).thenAnswer((_) async {});
    when(() => mockAudioPlayer.seek(any())).thenAnswer((_) async {});
    when(() => mockAudioPlayer.dispose()).thenAnswer((_) async {});

    bloc = PlayerBloc(
      getSurahAudioUseCase: mockUseCase,
      audioPlayer: mockAudioPlayer,
    );
  });

  tearDown(() {
    bloc.close();
  });

  const tSurah = SurahEntity(
    number: 1,
    name: 'سُورَةُ ٱلْفَاتِحَةِ',
    englishName: 'Al-Faatiha',
    englishNameTranslation: 'The Opening',
    numberOfAyahs: 7,
    revelationType: 'Meccan',
  );

  const tAyahs = [
    AyahEntity(
      number: 1,
      audioUrl: 'https://example.com/audio.mp3',
      text: 'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
      numberInSurah: 1,
      latinText: 'Bismillaahir Rahmaanir Raheem',
      translationText:
          'Dengan nama Allah Yang Maha Pengasih lagi Maha Penyayang',
    ),
  ];

  test('initial state should be PlayerInitial', () {
    expect(bloc.state, isA<PlayerInitial>());
  });

  blocTest<PlayerBloc, PlayerState>(
    'emits [PlayerLoading] and triggers play when PlaySurahEvent succeeds',
    build: () {
      when(
        () => mockUseCase(1, edition: any(named: 'edition')),
      ).thenAnswer((_) async => tAyahs);
      return bloc;
    },
    act: (bloc) =>
        bloc.add(const PlaySurahEvent(surah: tSurah, allSurahs: [tSurah])),
    expect: () => [const PlayerLoading(tSurah)],
    verify: (_) {
      verify(() => mockAudioPlayer.setAudioSource(any())).called(1);
      verify(() => mockAudioPlayer.play()).called(1);
    },
  );

  blocTest<PlayerBloc, PlayerState>(
    'emits [PlayerLoading, PlayerError] when PlaySurahEvent fails',
    build: () {
      when(
        () => mockUseCase(1, edition: any(named: 'edition')),
      ).thenThrow(Exception('Audio load error'));
      return bloc;
    },
    act: (bloc) =>
        bloc.add(const PlaySurahEvent(surah: tSurah, allSurahs: [tSurah])),
    expect: () => [const PlayerLoading(tSurah), isA<PlayerError>()],
  );
}
