import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_app/presentation/blocs/settings/settings_bloc.dart';
import 'package:quran_app/presentation/blocs/settings/settings_event.dart';
import 'package:quran_app/presentation/blocs/settings/settings_state.dart';

void main() {
  late SettingsBloc bloc;

  setUp(() {
    bloc = SettingsBloc();
  });

  tearDown(() {
    bloc.close();
  });

  test('initial state should be SettingsState.initial()', () {
    expect(bloc.state, SettingsState.initial());
  });

  blocTest<SettingsBloc, SettingsState>(
    'emits [isDarkMode: false] on ToggleThemeEvent when dark mode is true',
    build: () => bloc,
    act: (bloc) => bloc.add(ToggleThemeEvent()),
    expect: () => [
      const SettingsState(
        isDarkMode: false,
        arabicFontSize: 24.0,
        latinFontSize: 16.0,
      ),
    ],
  );

  blocTest<SettingsBloc, SettingsState>(
    'emits [arabicFontSize: 28.0] on ChangeArabicFontSizeEvent',
    build: () => bloc,
    act: (bloc) => bloc.add(const ChangeArabicFontSizeEvent(28.0)),
    expect: () => [
      const SettingsState(
        isDarkMode: true,
        arabicFontSize: 28.0,
        latinFontSize: 16.0,
      ),
    ],
  );

  blocTest<SettingsBloc, SettingsState>(
    'emits [latinFontSize: 18.0] on ChangeLatinFontSizeEvent',
    build: () => bloc,
    act: (bloc) => bloc.add(const ChangeLatinFontSizeEvent(18.0)),
    expect: () => [
      const SettingsState(
        isDarkMode: true,
        arabicFontSize: 24.0,
        latinFontSize: 18.0,
      ),
    ],
  );
}
