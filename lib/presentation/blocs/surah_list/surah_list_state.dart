import 'package:equatable/equatable.dart';
import 'package:quran_app/domain/entities/surah_entity.dart';

abstract class SurahListState extends Equatable {
  const SurahListState();

  @override
  List<Object?> get props => [];
}

/// Initial state before any data is loaded
class SurahListInitial extends SurahListState {}

/// API call in progress
class SurahListLoading extends SurahListState {}

/// All surahs loaded, optionally filtered by search
class SurahListLoaded extends SurahListState {
  final List<SurahEntity> allSurahs; // Full 114 list (never changes)
  final List<SurahEntity> displayedSurahs; // Filtered list shown in UI
  final String searchQuery;

  const SurahListLoaded({
    required this.allSurahs,
    required this.displayedSurahs,
    this.searchQuery = '',
  });

  @override
  List<Object?> get props => [allSurahs, displayedSurahs, searchQuery];
}

/// API call failed
class SurahListError extends SurahListState {
  final String message;
  const SurahListError(this.message);

  @override
  List<Object?> get props => [message];
}
