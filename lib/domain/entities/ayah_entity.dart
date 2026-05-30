import 'package:equatable/equatable.dart';

class AyahEntity extends Equatable {
  final int number;
  final String audioUrl;
  final String text;
  final int numberInSurah;
  final String latinText;
  final String translationText;

  const AyahEntity({
    required this.number,
    required this.audioUrl,
    required this.text,
    required this.numberInSurah,
    required this.latinText,
    required this.translationText,
  });

  @override
  List<Object?> get props => [
    number,
    audioUrl,
    text,
    numberInSurah,
    latinText,
    translationText,
  ];
}
