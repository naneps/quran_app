import 'package:quran_app/data/models/ayah_model.dart';

class SurahAudioModel {
  final int number;
  final String name;
  final String englishName;
  final List<AyahModel> ayahs;

  const SurahAudioModel({
    required this.number,
    required this.name,
    required this.englishName,
    required this.ayahs,
  });

  factory SurahAudioModel.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];

    if (rawData is List<dynamic>) {
      // Multiple editions format (e.g., audio, transliteration, translation combined)
      final audioData = rawData[0] as Map<String, dynamic>;
      final translitData = rawData[1] as Map<String, dynamic>;
      final translationData = rawData.length > 2
          ? rawData[2] as Map<String, dynamic>
          : null;

      final audioAyahs = audioData['ayahs'] as List<dynamic>;
      final translitAyahs = translitData['ayahs'] as List<dynamic>;
      final translationAyahs = translationData != null
          ? translationData['ayahs'] as List<dynamic>
          : null;

      final List<AyahModel> ayahs = [];
      for (int i = 0; i < audioAyahs.length; i++) {
        final audioJson = audioAyahs[i] as Map<String, dynamic>;

        final translitJson = i < translitAyahs.length
            ? translitAyahs[i] as Map<String, dynamic>
            : <String, dynamic>{'text': ''};

        final translationJson =
            (translationAyahs != null && i < translationAyahs.length)
            ? translationAyahs[i] as Map<String, dynamic>
            : <String, dynamic>{'text': ''};

        ayahs.add(
          AyahModel(
            number: audioJson['number'] as int,
            audioUrl: (audioJson['audio'] as String?) ?? '',
            text: (audioJson['text'] as String?) ?? '',
            numberInSurah: audioJson['numberInSurah'] as int,
            latinText: (translitJson['text'] as String?) ?? '',
            translationText: (translationJson['text'] as String?) ?? '',
          ),
        );
      }

      return SurahAudioModel(
        number: audioData['number'] as int,
        name: audioData['name'] as String,
        englishName: audioData['englishName'] as String,
        ayahs: ayahs,
      );
    } else {
      // Single edition format
      final data = rawData as Map<String, dynamic>;
      final ayahsList = data['ayahs'] as List<dynamic>;

      return SurahAudioModel(
        number: data['number'] as int,
        name: data['name'] as String,
        englishName: data['englishName'] as String,
        ayahs: ayahsList
            .map(
              (ayahJson) =>
                  AyahModel.fromJson(ayahJson as Map<String, dynamic>),
            )
            .toList(),
      );
    }
  }
}
