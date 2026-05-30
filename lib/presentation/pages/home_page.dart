import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app/core/theme/app_theme.dart';
import 'package:quran_app/presentation/blocs/player/player_bloc.dart';
import 'package:quran_app/presentation/blocs/player/player_event.dart';
import 'package:quran_app/presentation/blocs/player/player_state.dart';
import 'package:quran_app/presentation/blocs/surah_list/surah_list_bloc.dart';
import 'package:quran_app/presentation/blocs/surah_list/surah_list_event.dart';
import 'package:quran_app/presentation/blocs/surah_list/surah_list_state.dart';
import 'package:quran_app/presentation/pages/player_page.dart';
import 'package:quran_app/presentation/widgets/error_widget.dart';
import 'package:quran_app/presentation/widgets/search_bar_widget.dart';
import 'package:quran_app/presentation/widgets/surah_list_item.dart';
import 'package:quran_app/presentation/widgets/settings_bottom_sheet.dart';
import 'package:quran_app/presentation/widgets/shimmer_loading.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.music_note_rounded, color: AppTheme.accentColor),
            SizedBox(width: 8),
            Text('QURAN PLAYER'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) => const SettingsBottomSheet(),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Client-side Search input
          SearchBarWidget(
            onChanged: (query) {
              context.read<SurahListBloc>().add(SearchSurahsEvent(query));
            },
          ),

          // Surah list builder
          Expanded(
            child: BlocBuilder<SurahListBloc, SurahListState>(
              builder: (context, state) {
                if (state is SurahListInitial || state is SurahListLoading) {
                  return const SurahListShimmer();
                } else if (state is SurahListLoaded) {
                  final surahs = state.displayedSurahs;

                  if (surahs.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 64,
                            color: AppTheme.textSecondaryColor.withOpacity(0.5),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No Surahs found',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(color: AppTheme.textSecondaryColor),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Try searching with another keyword',
                            style: TextStyle(
                              color: AppTheme.textSecondaryColor,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return BlocBuilder<PlayerBloc, PlayerState>(
                    builder: (context, playerState) {
                      return ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: surahs.length,
                        itemBuilder: (context, index) {
                          final surah = surahs[index];

                          // Determine if this specific item is currently playing
                          bool isPlaying = false;
                          if (playerState is PlayerPlaying &&
                              playerState.surah.number == surah.number) {
                            isPlaying = true;
                          } else if (playerState is PlayerPaused &&
                              playerState.surah.number == surah.number) {
                            isPlaying = true;
                          } else if (playerState is PlayerLoading &&
                              playerState.surah.number == surah.number) {
                            isPlaying = true;
                          }

                          return SurahListItem(
                            surah: surah,
                            isPlaying: isPlaying,
                            onTap: () {
                              // 1. Dispatch PlaySurahEvent to PlayerBloc
                              context.read<PlayerBloc>().add(
                                PlaySurahEvent(
                                  surah: surah,
                                  allSurahs: state.allSurahs,
                                ),
                              );
                              // 2. Navigate to PlayerPage
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const PlayerPage(),
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  );
                } else if (state is SurahListError) {
                  return QuranErrorWidget(
                    message: state.message,
                    onRetry: () {
                      context.read<SurahListBloc>().add(LoadSurahsEvent());
                    },
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}
