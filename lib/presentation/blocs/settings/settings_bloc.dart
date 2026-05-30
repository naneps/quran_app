import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app/presentation/blocs/settings/settings_event.dart';
import 'package:quran_app/presentation/blocs/settings/settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc() : super(SettingsState.initial()) {
    on<ToggleThemeEvent>(_onToggleTheme);
    on<ChangeArabicFontSizeEvent>(_onChangeArabicFontSize);
    on<ChangeLatinFontSizeEvent>(_onChangeLatinFontSize);
  }

  void _onToggleTheme(ToggleThemeEvent event, Emitter<SettingsState> emit) {
    emit(state.copyWith(isDarkMode: !state.isDarkMode));
  }

  void _onChangeArabicFontSize(
    ChangeArabicFontSizeEvent event,
    Emitter<SettingsState> emit,
  ) {
    emit(state.copyWith(arabicFontSize: event.size));
  }

  void _onChangeLatinFontSize(
    ChangeLatinFontSizeEvent event,
    Emitter<SettingsState> emit,
  ) {
    emit(state.copyWith(latinFontSize: event.size));
  }
}
