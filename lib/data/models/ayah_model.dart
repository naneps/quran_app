import 'package:quran_app/domain/entities/ayah_entity.dart';

class AyahModel extends AyahEntity {
  const AyahModel({
    required super.number,
    required super.audioUrl,
    required super.text,
    required super.numberInSurah,
    required super.latinText,
    required super.translationText,
  });

  factory AyahModel.fromJson(Map<String, dynamic> json) {
    return AyahModel(
      number: json['number'] as int,
      audioUrl: json['audio'] as String,
      text: json['text'] as String,
      numberInSurah: json['numberInSurah'] as int,
      latinText: (json['latinText'] as String?) ?? '',
      translationText: (json['translationText'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'number': number,
    'audio': audioUrl,
    'text': text,
    'numberInSurah': numberInSurah,
    'latinText': latinText,
    'translationText': translationText,
  };
}
