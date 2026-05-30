import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app/core/constants/api_constants.dart';
import 'package:quran_app/core/theme/app_theme.dart';
import 'package:quran_app/presentation/blocs/player/player_bloc.dart';
import 'package:quran_app/presentation/blocs/player/player_event.dart';
import 'package:quran_app/presentation/blocs/player/player_state.dart';
import 'package:quran_app/presentation/blocs/settings/settings_bloc.dart';
import 'package:quran_app/presentation/widgets/player_controls.dart';
import 'package:quran_app/presentation/widgets/progress_bar_widget.dart';
import 'package:quran_app/presentation/widgets/shimmer_loading.dart';

class PlayerPage extends StatelessWidget {
  const PlayerPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Intercept back button to stop audio playback
    return PopScope(
      canPop: true,
      onPopInvoked: (didPop) {
        context.read<PlayerBloc>().add(StopPlayerEvent());
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('NOW PLAYING'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () {
              context.read<PlayerBloc>().add(StopPlayerEvent());
              Navigator.pop(context);
            },
          ),
          actions: [
            // Select Reciter Menu
            PopupMenuButton<String>(
              icon: const Icon(
                Icons.record_voice_over_rounded,
                color: AppTheme.accentColor,
              ),
              tooltip: 'Select Reciter',
              onSelected: (reciterId) {
                context.read<PlayerBloc>().add(ChangeReciterEvent(reciterId));
              },
              itemBuilder: (context) {
                return ApiConstants.reciters.map((reciter) {
                  return PopupMenuItem<String>(
                    value: reciter['id'],
                    child: Text(reciter['name'] ?? ''),
                  );
                }).toList();
              },
            ),
          ],
        ),
        body: BlocBuilder<PlayerBloc, PlayerState>(
          builder: (context, state) {
            if (state is PlayerInitial || state is PlayerStopped) {
              return const Center(child: Text('No Surah selected.'));
            }

            if (state is PlayerError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline_rounded,
                        color: Colors.redAccent,
                        size: 60,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Playback Error',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        state.message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.redAccent),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryColor,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Go Back'),
                      ),
                    ],
                  ),
                ),
              );
            }

            // Read the state values
            final surah = (state is PlayerLoading)
                ? state.surah
                : (state as dynamic).surah;
            final isBuffering = state is PlayerLoading;

            final position = (state is PlayerPlaying)
                ? state.position
                : (state is PlayerPaused)
                ? state.position
                : Duration.zero;
            final duration = (state is PlayerPlaying)
                ? state.duration
                : (state is PlayerPaused)
                ? state.duration
                : Duration.zero;
            final currentAyah = (state is PlayerPlaying)
                ? state.currentAyah
                : (state is PlayerPaused)
                ? state.currentAyah
                : null;
            final isPlaying = state is PlayerPlaying;

            // Get dynamic preferences from SettingsBloc
            final settingsState = context.watch<SettingsBloc>().state;
            final arabicFontSize = settingsState.arabicFontSize;
            final latinFontSize = settingsState.latinFontSize;

            return SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 16),

                  // Surah Metadata Text
                  Text(
                    surah.englishName,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${surah.englishNameTranslation} • ${surah.revelationType}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),

                  // Current Ayah Text Box (renders Arabic, Latin transliteration, and translation text)
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 24),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardTheme.color,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color:
                              Theme.of(context).colorScheme.brightness ==
                                  Brightness.dark
                              ? const Color(0xFF1F322D)
                              : const Color(0xFFE2E8E6),
                          width: 1,
                        ),
                      ),
                      child: isBuffering
                          ? const Padding(
                              padding: EdgeInsets.symmetric(vertical: 24),
                              child: ShimmerLoading(
                                child: AyahDetailShimmer(),
                              ),
                            )
                          : currentAyah != null
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Center(
                                    child: SingleChildScrollView(
                                      physics: const BouncingScrollPhysics(),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          // Arabic script text
                                          Text(
                                            currentAyah.text,
                                            textAlign: TextAlign.center,
                                            textDirection: TextDirection.rtl,
                                            style: TextStyle(
                                              fontSize: arabicFontSize,
                                              height: 1.6,
                                              fontWeight: FontWeight.bold,
                                              color: AppTheme.accentColor,
                                            ),
                                          ),
                                          const SizedBox(height: 16),
                                          // Transliteration / Latin script text
                                          Text(
                                            currentAyah.latinText,
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: latinFontSize,
                                              height: 1.4,
                                              color:
                                                  Theme.of(context)
                                                          .colorScheme
                                                          .brightness ==
                                                      Brightness.dark
                                                  ? AppTheme.textPrimaryColor
                                                  : const Color(0xFF1E2826),
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          // Meaning / Indonesian translation
                                          Text(
                                            currentAyah.translationText,
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: latinFontSize - 1,
                                              height: 1.4,
                                              fontStyle: FontStyle.italic,
                                              color:
                                                  AppTheme.textSecondaryColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Ayah ${currentAyah.numberInSurah} of ${surah.numberOfAyahs}',
                                  style: const TextStyle(
                                    color: AppTheme.textSecondaryColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            )
                          : const Center(
                              child: Text(
                                'Buffering recitation stream...',
                                style: TextStyle(
                                  color: AppTheme.textSecondaryColor,
                                ),
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Progress Bar Slider
                  ProgressBarWidget(
                    position: position,
                    duration: duration,
                    enabled: !isBuffering,
                    onSeek: (progressDouble) {
                      final targetMs =
                          (progressDouble * duration.inMilliseconds).round();
                      context.read<PlayerBloc>().add(
                        SeekPlayerEvent(Duration(milliseconds: targetMs)),
                      );
                    },
                  ),
                  const SizedBox(height: 12),

                  // Player Controls
                  PlayerControls(
                    isPlaying: isPlaying,
                    onPlay: () =>
                        context.read<PlayerBloc>().add(ResumePlayerEvent()),
                    onPause: () =>
                        context.read<PlayerBloc>().add(PausePlayerEvent()),
                    onStop: () =>
                        context.read<PlayerBloc>().add(StopPlayerEvent()),
                    onNext: () =>
                        context.read<PlayerBloc>().add(NextSurahEvent()),
                    onPrevious: () =>
                        context.read<PlayerBloc>().add(PreviousSurahEvent()),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
