import 'package:equatable/equatable.dart';

abstract class SurahListEvent extends Equatable {
  const SurahListEvent();

  @override
  List<Object?> get props => [];
}

/// Triggered on app start to fetch all 114 surahs
class LoadSurahsEvent extends SurahListEvent {}

/// Triggered on every keystroke in the search bar
class SearchSurahsEvent extends SurahListEvent {
  final String query;
  const SearchSurahsEvent(this.query);

  @override
  List<Object?> get props => [query];
}
