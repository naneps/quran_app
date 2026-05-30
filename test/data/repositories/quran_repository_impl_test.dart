import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quran_app/core/errors/failures.dart';
import 'package:quran_app/data/datasources/quran_remote_datasource.dart';
import 'package:quran_app/data/models/ayah_model.dart';
import 'package:quran_app/data/models/surah_model.dart';
import 'package:quran_app/data/repositories/quran_repository_impl.dart';

class MockQuranRemoteDataSource extends Mock implements QuranRemoteDataSource {}

void main() {
  late QuranRepositoryImpl repository;
  late MockQuranRemoteDataSource mockRemoteDataSource;

  setUp(() {
    mockRemoteDataSource = MockQuranRemoteDataSource();
    repository = QuranRepositoryImpl(remoteDataSource: mockRemoteDataSource);
  });

  group('getAllSurahs', () {
    const tSurahModelList = [
      SurahModel(
        number: 1,
        name: 'سُورَةُ ٱلْفَاتِحَةِ',
        englishName: 'Al-Faatiha',
        englishNameTranslation: 'The Opening',
        numberOfAyahs: 7,
        revelationType: 'Meccan',
      ),
    ];

    test(
      'should return remote data when call to remote data source is successful',
      () async {
        // arrange
        when(
          () => mockRemoteDataSource.getAllSurahs(),
        ).thenAnswer((_) async => tSurahModelList);

        // act
        final result = await repository.getAllSurahs();

        // assert
        expect(result, tSurahModelList);
        verify(() => mockRemoteDataSource.getAllSurahs()).called(1);
      },
    );

    test(
      'should throw ServerFailure when call to remote data source throws ServerException',
      () async {
        // arrange
        when(
          () => mockRemoteDataSource.getAllSurahs(),
        ).thenThrow(ServerException('Server error'));

        // act & assert
        expect(() => repository.getAllSurahs(), throwsA(isA<ServerFailure>()));
        verify(() => mockRemoteDataSource.getAllSurahs()).called(1);
      },
    );

    test(
      'should throw NetworkFailure when call to remote data source throws NetworkException',
      () async {
        // arrange
        when(
          () => mockRemoteDataSource.getAllSurahs(),
        ).thenThrow(NetworkException('No internet'));

        // act & assert
        expect(() => repository.getAllSurahs(), throwsA(isA<NetworkFailure>()));
        verify(() => mockRemoteDataSource.getAllSurahs()).called(1);
      },
    );
  });

  group('getSurahAudio', () {
    const tAyahModelList = [
      AyahModel(
        number: 1,
        audioUrl: 'https://example.com/audio.mp3',
        text: 'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
        numberInSurah: 1,
        latinText: 'Bismillaahir Rahmaanir Raheem',
        translationText:
            'Dengan nama Allah Yang Maha Pengasih lagi Maha Penyayang',
      ),
    ];

    test(
      'should return remote data when call to remote data source is successful',
      () async {
        // arrange
        when(
          () => mockRemoteDataSource.getSurahAudio(1, 'ar.alafasy'),
        ).thenAnswer((_) async => tAyahModelList);

        // act
        final result = await repository.getSurahAudio(1, 'ar.alafasy');

        // assert
        expect(result, tAyahModelList);
        verify(
          () => mockRemoteDataSource.getSurahAudio(1, 'ar.alafasy'),
        ).called(1);
      },
    );
  });
}
