import 'package:equatable/equatable.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

class ToggleThemeEvent extends SettingsEvent {}

class ChangeArabicFontSizeEvent extends SettingsEvent {
  final double size;
  const ChangeArabicFontSizeEvent(this.size);

  @override
  List<Object?> get props => [size];
}

class ChangeLatinFontSizeEvent extends SettingsEvent {
  final double size;
  const ChangeLatinFontSizeEvent(this.size);

  @override
  List<Object?> get props => [size];
}
