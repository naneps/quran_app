import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app/core/theme/app_theme.dart';
import 'package:quran_app/presentation/blocs/settings/settings_bloc.dart';
import 'package:quran_app/presentation/blocs/settings/settings_event.dart';
import 'package:quran_app/presentation/blocs/settings/settings_state.dart';

class SettingsBottomSheet extends StatelessWidget {
  const SettingsBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, state) {
        final textTheme = Theme.of(context).textTheme;
        final dividerColor = state.isDarkMode
            ? const Color(0xFF1F322D)
            : const Color(0xFFE2E8E6);

        return Container(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Draggable line handle
              Center(
                child: Container(
                  width: 48,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.textSecondaryColor.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Text(
                'Settings',
                style: textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              // Dark Mode toggle
              SwitchListTile.adaptive(
                title: Text(
                  'Dark Mode',
                  style: textTheme.titleLarge?.copyWith(fontSize: 16),
                ),
                subtitle: const Text('Toggle light and dark themes'),
                secondary: Icon(
                  state.isDarkMode
                      ? Icons.dark_mode_rounded
                      : Icons.light_mode_rounded,
                  color: AppTheme.accentColor,
                ),
                value: state.isDarkMode,
                onChanged: (val) {
                  context.read<SettingsBloc>().add(ToggleThemeEvent());
                },
                activeColor: AppTheme.accentColor,
              ),

              Divider(color: dividerColor, height: 32),

              // Arabic Font Size slider
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Arabic Font Size',
                      style: textTheme.titleLarge?.copyWith(fontSize: 16),
                    ),
                    Text(
                      '${state.arabicFontSize.toInt()} px',
                      style: textTheme.titleLarge?.copyWith(
                        color: AppTheme.accentColor,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              Slider(
                min: 14.0,
                max: 36.0,
                divisions: 11,
                value: state.arabicFontSize,
                onChanged: (value) {
                  context.read<SettingsBloc>().add(
                    ChangeArabicFontSizeEvent(value),
                  );
                },
              ),

              const SizedBox(height: 8),

              // Latin Font Size slider
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Latin/Trans. Font Size',
                      style: textTheme.titleLarge?.copyWith(fontSize: 16),
                    ),
                    Text(
                      '${state.latinFontSize.toInt()} px',
                      style: textTheme.titleLarge?.copyWith(
                        color: AppTheme.accentColor,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              Slider(
                min: 12.0,
                max: 32.0,
                divisions: 10,
                value: state.latinFontSize,
                onChanged: (value) {
                  context.read<SettingsBloc>().add(
                    ChangeLatinFontSizeEvent(value),
                  );
                },
              ),

              const SizedBox(height: 16),

              // Live preview box
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: state.isDarkMode
                      ? AppTheme.surfaceColor
                      : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: dividerColor, width: 1),
                ),
                child: Column(
                  children: [
                    const Text(
                      'PREVIEW',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textSecondaryColor,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        fontSize: state.arabicFontSize,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.accentColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Bismillaahir Rahmaanir Raheem',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: state.latinFontSize,
                        color: state.isDarkMode
                            ? AppTheme.textPrimaryColor
                            : const Color(0xFF1E2826),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
