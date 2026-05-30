import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quran_app/domain/entities/surah_entity.dart';
import 'package:quran_app/domain/usecases/get_all_surahs_usecase.dart';
import 'package:quran_app/presentation/blocs/surah_list/surah_list_bloc.dart';
import 'package:quran_app/presentation/blocs/surah_list/surah_list_event.dart';
import 'package:quran_app/presentation/blocs/surah_list/surah_list_state.dart';

class MockGetAllSurahsUseCase extends Mock implements GetAllSurahsUseCase {}

void main() {
  late SurahListBloc bloc;
  late MockGetAllSurahsUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockGetAllSurahsUseCase();
    bloc = SurahListBloc(getAllSurahsUseCase: mockUseCase);
  });

  tearDown(() {
    bloc.close();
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
    SurahEntity(
      number: 2,
      name: 'سُورَةُ الْبَقَرَةِ',
      englishName: 'Al-Baqara',
      englishNameTranslation: 'The Cow',
      numberOfAyahs: 286,
      revelationType: 'Medinan',
    ),
  ];

  test('initial state should be SurahListInitial', () {
    expect(bloc.state, isA<SurahListInitial>());
  });

  blocTest<SurahListBloc, SurahListState>(
    'emits [SurahListLoading, SurahListLoaded] when LoadSurahsEvent succeeds',
    build: () {
      when(() => mockUseCase()).thenAnswer((_) async => tSurahList);
      return bloc;
    },
    act: (bloc) => bloc.add(LoadSurahsEvent()),
    expect: () => [isA<SurahListLoading>(), isA<SurahListLoaded>()],
  );

  blocTest<SurahListBloc, SurahListState>(
    'emits [SurahListLoading, SurahListError] when LoadSurahsEvent fails',
    build: () {
      when(() => mockUseCase()).thenThrow(Exception('Server error'));
      return bloc;
    },
    act: (bloc) => bloc.add(LoadSurahsEvent()),
    expect: () => [isA<SurahListLoading>(), isA<SurahListError>()],
  );

  blocTest<SurahListBloc, SurahListState>(
    'emits filtered SurahListLoaded on SearchSurahsEvent',
    build: () => bloc,
    seed: () => const SurahListLoaded(
      allSurahs: tSurahList,
      displayedSurahs: tSurahList,
    ),
    act: (bloc) => bloc.add(const SearchSurahsEvent('Baqara')),
    expect: () => [
      isA<SurahListLoaded>().having(
        (state) => state.displayedSurahs.length,
        'displayed count',
        1,
      ),
    ],
  );
}
