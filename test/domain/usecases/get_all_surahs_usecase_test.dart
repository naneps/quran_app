import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quran_app/domain/entities/surah_entity.dart';
import 'package:quran_app/domain/repositories/quran_repository.dart';
import 'package:quran_app/domain/usecases/get_all_surahs_usecase.dart';

class MockQuranRepository extends Mock implements QuranRepository {}

void main() {
  late GetAllSurahsUseCase useCase;
  late MockQuranRepository mockRepository;

  setUp(() {
    mockRepository = MockQuranRepository();
    useCase = GetAllSurahsUseCase(mockRepository);
  });

  const tSurahList = [
    SurahEntity(
      number: 1,
      name: 'سُورَةُ ٱلْفَاتِحَةِ',
      englishName: 'Al-Faatiha',
      englishNameTranslation: 'The Opening',
      numberOfAyahs: 7,
      revelationType: 'Meccan',
    ),
  ];

  test('should get all surahs from the repository', () async {
    // arrange
    when(
      () => mockRepository.getAllSurahs(),
    ).thenAnswer((_) async => tSurahList);

    // act
    final result = await useCase();

    // assert
    expect(result, tSurahList);
    verify(() => mockRepository.getAllSurahs()).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
