import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app/domain/usecases/get_all_surahs_usecase.dart';
import 'package:quran_app/presentation/blocs/surah_list/surah_list_event.dart';
import 'package:quran_app/presentation/blocs/surah_list/surah_list_state.dart';

class SurahListBloc extends Bloc<SurahListEvent, SurahListState> {
  final GetAllSurahsUseCase getAllSurahsUseCase;

  SurahListBloc({required this.getAllSurahsUseCase})
    : super(SurahListInitial()) {
    on<LoadSurahsEvent>(_onLoadSurahs);
    on<SearchSurahsEvent>(_onSearchSurahs);
  }

  Future<void> _onLoadSurahs(
    LoadSurahsEvent event,
    Emitter<SurahListState> emit,
  ) async {
    emit(SurahListLoading());
    try {
      final surahs = await getAllSurahsUseCase();
      emit(SurahListLoaded(allSurahs: surahs, displayedSurahs: surahs));
    } catch (e) {
      emit(SurahListError(e.toString()));
    }
  }

  void _onSearchSurahs(SearchSurahsEvent event, Emitter<SurahListState> emit) {
    final currentState = state;
    if (currentState is SurahListLoaded) {
      final query = event.query.toLowerCase().trim();
      final filtered = query.isEmpty
          ? currentState.allSurahs
          : currentState.allSurahs.where((s) {
              final englishNameMatch = s.englishName.toLowerCase().contains(
                query,
              );
              final translationMatch = s.englishNameTranslation
                  .toLowerCase()
                  .contains(query);
              final arabicNameMatch = s.name.contains(query);
              final numberMatch = s.number.toString() == query;
              return englishNameMatch ||
                  translationMatch ||
                  arabicNameMatch ||
                  numberMatch;
            }).toList();

      emit(
        SurahListLoaded(
          allSurahs: currentState.allSurahs,
          displayedSurahs: filtered,
          searchQuery: event.query,
        ),
      );
    }
  }
}
