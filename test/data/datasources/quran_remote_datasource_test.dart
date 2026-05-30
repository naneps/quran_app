import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:http/http.dart' as http;
import 'package:quran_app/data/datasources/quran_remote_datasource.dart';

class MockHttpClient extends Mock implements http.Client {}

void main() {
  late QuranRemoteDataSourceImpl dataSource;
  late MockHttpClient mockHttpClient;

  setUp(() {
    mockHttpClient = MockHttpClient();
    dataSource = QuranRemoteDataSourceImpl(client: mockHttpClient);
    registerFallbackValue(Uri.parse('https://api.alquran.cloud/v1/surah'));
  });

  group('getAllSurahs', () {
    const tJsonResponse =
        '{"code": 200, "status": "OK", "data": [{"number": 1, "name": "Al-Faatiha", "englishName": "Al-Faatiha", "englishNameTranslation": "The Opening", "numberOfAyahs": 7, "revelationType": "Meccan"}]}';

    test(
      'should perform a GET request and return a list of SurahModels when code is 200',
      () async {
        // arrange
        when(
          () => mockHttpClient.get(any()),
        ).thenAnswer((_) async => http.Response(tJsonResponse, 200));

        // act
        final result = await dataSource.getAllSurahs();

        // assert
        expect(result.length, 1);
        expect(result.first.englishName, 'Al-Faatiha');
      },
    );

    test('should throw ServerException when status code is not 200', () async {
      // arrange
      when(
        () => mockHttpClient.get(any()),
      ).thenAnswer((_) async => http.Response('Something went wrong', 404));

      // act
      final call = dataSource.getAllSurahs();

      // assert
      expect(() => call, throwsA(isA<ServerException>()));
    });
  });
}
