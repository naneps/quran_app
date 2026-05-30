import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:just_audio/just_audio.dart';
import 'package:quran_app/core/theme/app_theme.dart';
import 'package:quran_app/data/datasources/quran_remote_datasource.dart';
import 'package:quran_app/data/repositories/quran_repository_impl.dart';
import 'package:quran_app/domain/repositories/quran_repository.dart';
import 'package:quran_app/domain/usecases/get_all_surahs_usecase.dart';
import 'package:quran_app/domain/usecases/get_surah_audio_usecase.dart';
import 'package:quran_app/presentation/blocs/player/player_bloc.dart';
import 'package:quran_app/presentation/blocs/settings/settings_bloc.dart';
import 'package:quran_app/presentation/blocs/settings/settings_state.dart';
import 'package:quran_app/presentation/blocs/surah_list/surah_list_bloc.dart';
import 'package:quran_app/presentation/blocs/surah_list/surah_list_event.dart';
import 'package:quran_app/presentation/pages/home_page.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // External
  sl.registerLazySingleton(() => http.Client());
  sl.registerFactory(() => AudioPlayer());

  // Data Sources
  sl.registerLazySingleton<QuranRemoteDataSource>(
    () => QuranRemoteDataSourceImpl(client: sl()),
  );

  // Repositories
  sl.registerLazySingleton<QuranRepository>(
    () => QuranRepositoryImpl(remoteDataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetAllSurahsUseCase(sl()));
  sl.registerLazySingleton(() => GetSurahAudioUseCase(sl()));

  // BLoCs
  sl.registerFactory(() => SurahListBloc(getAllSurahsUseCase: sl()));
  sl.registerFactory(
    () => PlayerBloc(getSurahAudioUseCase: sl(), audioPlayer: sl()),
  );
  sl.registerLazySingleton(() => SettingsBloc());
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SurahListBloc>(
          create: (context) => sl<SurahListBloc>()..add(LoadSurahsEvent()),
        ),
        BlocProvider<PlayerBloc>(create: (context) => sl<PlayerBloc>()),
        BlocProvider<SettingsBloc>(create: (context) => sl<SettingsBloc>()),
      ],
      child: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, settingsState) {
          return MaterialApp(
            title: 'Quran Audio Player',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: settingsState.isDarkMode
                ? ThemeMode.dark
                : ThemeMode.light,
            debugShowCheckedModeBanner: false,
            home: const HomePage(),
          );
        },
      ),
    );
  }
}
