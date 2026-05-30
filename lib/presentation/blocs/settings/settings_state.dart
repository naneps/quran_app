import 'package:equatable/equatable.dart';

class SettingsState extends Equatable {
  final bool isDarkMode;
  final double arabicFontSize;
  final double latinFontSize;

  const SettingsState({
    required this.isDarkMode,
    required this.arabicFontSize,
    required this.latinFontSize,
  });

  factory SettingsState.initial() {
    return const SettingsState(
      isDarkMode: true,
      arabicFontSize: 24.0, // Default Arabic font size
      latinFontSize:
          16.0, // Default Latin font size (transliteration and translation)
    );
  }

  SettingsState copyWith({
    bool? isDarkMode,
    double? arabicFontSize,
    double? latinFontSize,
  }) {
    return SettingsState(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      arabicFontSize: arabicFontSize ?? this.arabicFontSize,
      latinFontSize: latinFontSize ?? this.latinFontSize,
    );
  }

  @override
  List<Object?> get props => [isDarkMode, arabicFontSize, latinFontSize];
}
