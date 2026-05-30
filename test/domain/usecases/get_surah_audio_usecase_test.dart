import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quran_app/domain/entities/ayah_entity.dart';
import 'package:quran_app/domain/repositories/quran_repository.dart';
import 'package:quran_app/domain/usecases/get_surah_audio_usecase.dart';

class MockQuranRepository extends Mock implements QuranRepository {}

void main() {
  late GetSurahAudioUseCase useCase;
  late MockQuranRepository mockRepository;

  setUp(() {
    mockRepository = MockQuranRepository();
    useCase = GetSurahAudioUseCase(mockRepository);
  });

  const tAyahList = [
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

  test('should get surah ayah audio from the repository', () async {
    // arrange
    when(
      () => mockRepository.getSurahAudio(1, 'ar.alafasy'),
    ).thenAnswer((_) async => tAyahList);

    // act
    final result = await useCase(1);

    // assert
    expect(result, tAyahList);
    verify(() => mockRepository.getSurahAudio(1, 'ar.alafasy')).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
